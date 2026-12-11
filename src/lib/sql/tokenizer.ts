/**
 * A small lexer for the subset of PostgreSQL lexical rules the validator needs.
 *
 * It is deliberately not a full parser: its job is to tell code apart from
 * string literals, quoted identifiers and comments, so the validator's checks
 * (keywords, semicolons, table references) can't be fooled by text hidden in a
 * string or a comment.
 */

export type TokenType =
  | "word" // keyword or unquoted identifier (value lower-cased)
  | "qident" // "quoted identifier" (value = exact inner text)
  | "string" // any string literal: '...', E'...', $$...$$, $tag$...$tag$
  | "number"
  | "param" // $1, $2 ...
  | "op" // operators: = <> :: + - etc.
  | "punct" // ( ) , ; . [ ] :
  | "comment"; // -- line or /* block */ comment

export interface Token {
  type: TokenType;
  value: string;
  /** Offset of the first character in the source. */
  start: number;
}

export class SqlTokenizeError extends Error {}

const OP_CHARS = new Set(["+", "-", "*", "/", "<", ">", "=", "~", "!", "@", "#", "%", "^", "&", "|", "`", "?"]);
const PUNCT_CHARS = new Set(["(", ")", ",", ";", ".", "[", "]", ":"]);

const isIdentStart = (c: string) => /[A-Za-z_\u0080-￿]/.test(c);
const isIdentPart = (c: string) => /[A-Za-z0-9_$\u0080-￿]/.test(c);
const isDigit = (c: string) => c >= "0" && c <= "9";

export function tokenize(sql: string): Token[] {
  const tokens: Token[] = [];
  const n = sql.length;
  let i = 0;

  const readQuoted = (start: number, quote: string, backslashEscapes: boolean): number => {
    // `start` points at the opening quote; returns index just past the closing quote.
    let j = start + 1;
    while (j < n) {
      const c = sql[j];
      if (backslashEscapes && c === "\\") {
        j += 2;
        continue;
      }
      if (c === quote) {
        if (sql[j + 1] === quote) {
          j += 2; // doubled quote = escaped quote
          continue;
        }
        return j + 1;
      }
      j++;
    }
    throw new SqlTokenizeError(quote === '"' ? "Unterminated quoted identifier" : "Unterminated string literal");
  };

  while (i < n) {
    const c = sql[i] as string;
    const next = sql[i + 1];

    if (/\s/.test(c)) {
      i++;
      continue;
    }

    // Comments
    if (c === "-" && next === "-") {
      const end = sql.indexOf("\n", i);
      const stop = end === -1 ? n : end;
      tokens.push({ type: "comment", value: sql.slice(i, stop), start: i });
      i = stop;
      continue;
    }
    if (c === "/" && next === "*") {
      // Postgres block comments nest.
      let depth = 1;
      let j = i + 2;
      while (j < n && depth > 0) {
        if (sql[j] === "/" && sql[j + 1] === "*") {
          depth++;
          j += 2;
        } else if (sql[j] === "*" && sql[j + 1] === "/") {
          depth--;
          j += 2;
        } else {
          j++;
        }
      }
      if (depth > 0) throw new SqlTokenizeError("Unterminated block comment");
      tokens.push({ type: "comment", value: sql.slice(i, j), start: i });
      i = j;
      continue;
    }

    // String literals
    if (c === "'") {
      const end = readQuoted(i, "'", false);
      tokens.push({ type: "string", value: sql.slice(i, end), start: i });
      i = end;
      continue;
    }

    // Dollar-quoted strings and positional parameters
    if (c === "$") {
      if (next !== undefined && isDigit(next)) {
        let j = i + 1;
        while (j < n && isDigit(sql[j] as string)) j++;
        tokens.push({ type: "param", value: sql.slice(i, j), start: i });
        i = j;
        continue;
      }
      const tagMatch = /^\$([A-Za-z_\u0080-￿][A-Za-z0-9_\u0080-￿]*)?\$/.exec(sql.slice(i));
      if (tagMatch) {
        const tag = tagMatch[0];
        const close = sql.indexOf(tag, i + tag.length);
        if (close === -1) throw new SqlTokenizeError("Unterminated dollar-quoted string");
        const end = close + tag.length;
        tokens.push({ type: "string", value: sql.slice(i, end), start: i });
        i = end;
        continue;
      }
      throw new SqlTokenizeError(`Unexpected character "$" at position ${i}`);
    }

    // Quoted identifiers
    if (c === '"') {
      const end = readQuoted(i, '"', false);
      const inner = sql.slice(i + 1, end - 1).replace(/""/g, '"');
      tokens.push({ type: "qident", value: inner, start: i });
      i = end;
      continue;
    }

    // Words, including string prefixes like E'..', B'..', X'..', N'..', U&'..'
    if (isIdentStart(c)) {
      let j = i + 1;
      while (j < n && isIdentPart(sql[j] as string)) j++;
      const word = sql.slice(i, j);
      const lower = word.toLowerCase();
      if (sql[j] === "'" && ["e", "b", "x", "n"].includes(lower)) {
        const end = readQuoted(j, "'", lower === "e");
        tokens.push({ type: "string", value: sql.slice(i, end), start: i });
        i = end;
        continue;
      }
      if (lower === "u" && sql[j] === "&" && (sql[j + 1] === "'" || sql[j + 1] === '"')) {
        const quote = sql[j + 1] as string;
        const end = readQuoted(j + 1, quote, false);
        tokens.push(
          quote === "'"
            ? { type: "string", value: sql.slice(i, end), start: i }
            : { type: "qident", value: sql.slice(j + 2, end - 1), start: i },
        );
        i = end;
        continue;
      }
      tokens.push({ type: "word", value: lower, start: i });
      i = j;
      continue;
    }

    // Numbers: 42, 3.14, .5, 1e10
    if (isDigit(c) || (c === "." && next !== undefined && isDigit(next))) {
      const m = /^(\d+\.?\d*|\.\d+)([eE][+-]?\d+)?/.exec(sql.slice(i));
      const text = m ? m[0] : c;
      tokens.push({ type: "number", value: text, start: i });
      i += text.length;
      continue;
    }

    // Typecast operator
    if (c === ":" && next === ":") {
      tokens.push({ type: "op", value: "::", start: i });
      i += 2;
      continue;
    }

    if (PUNCT_CHARS.has(c)) {
      tokens.push({ type: "punct", value: c, start: i });
      i++;
      continue;
    }

    if (OP_CHARS.has(c)) {
      let j = i;
      // An operator run stops where a comment would start.
      while (
        j < n &&
        OP_CHARS.has(sql[j] as string) &&
        !(sql[j] === "-" && sql[j + 1] === "-") &&
        !(sql[j] === "/" && sql[j + 1] === "*")
      ) {
        j++;
      }
      if (j === i) j = i + 1;
      tokens.push({ type: "op", value: sql.slice(i, j), start: i });
      i = j;
      continue;
    }

    if (c === "\\") {
      throw new SqlTokenizeError("Backslash commands are not allowed");
    }
    throw new SqlTokenizeError(`Unexpected character "${c}" at position ${i}`);
  }

  return tokens;
}
