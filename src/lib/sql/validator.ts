import { ALLOWED_TABLES, DATA_SCHEMA } from "../dataset";
import { SqlTokenizeError, tokenize, type Token } from "./tokenizer";

/**
 * Application-level SQL guard for model-written queries.
 *
 * This is ONE layer of several (see README "Safety design"): the database role
 * is read-only and column-restricted, every query runs in a READ ONLY
 * transaction with a statement timeout, and results are row-capped. The
 * validator's job is to reject anything that isn't a single, plain SELECT over
 * the allow-listed tables *before* it reaches Postgres, and to return an error
 * message the model can act on.
 *
 * It errs on the side of rejecting: a false positive costs the model one retry,
 * a false negative is handled by the database layer.
 */

export interface ValidatorOptions {
  allowedTables?: readonly string[];
  allowedSchemas?: readonly string[];
  maxLength?: number;
}

export type ValidationResult =
  | { ok: true; sql: string; tables: string[] }
  | { ok: false; error: string };

export const MAX_SQL_LENGTH = 8000;

/** Words that never belong in a read-only query (DML, DDL, DCL, session/txn control). */
const FORBIDDEN_KEYWORDS = new Set([
  // data modification (also catches data-modifying CTEs: WITH x AS (DELETE ...))
  "insert", "update", "delete", "merge", "truncate", "returning",
  // SELECT ... INTO creates a table
  "into",
  // DDL / DCL / utility statements
  "create", "alter", "drop", "grant", "revoke", "copy", "call", "do", "execute", "prepare",
  "deallocate", "declare", "lock", "vacuum", "analyze", "analyse", "reindex", "listen", "notify",
  "unlisten", "explain",
  // session & transaction control
  "set", "begin", "commit", "rollback", "savepoint",
]);

/** Functions that can read files, talk to other servers, change settings, sleep, or run dynamic SQL. */
const FORBIDDEN_FUNCTIONS = new Set([
  "dblink", "dblink_exec", "dblink_connect", "dblink_send_query",
  "query_to_xml", "query_to_xmlschema", "query_to_xml_and_xmlschema",
  "table_to_xml", "table_to_xmlschema", "table_to_xml_and_xmlschema",
  "cursor_to_xml", "cursor_to_xmlschema", "schema_to_xml", "database_to_xml",
  "set_config", "current_setting",
  "nextval", "setval", "currval", "lastval",
  "txid_current", "txid_current_if_assigned",
]);

/** Set-returning functions allowed in FROM (they read no tables). */
const ALLOWED_TABLE_FUNCTIONS = new Set(["generate_series", "unnest"]);

/** Functions whose argument list uses the FROM keyword (`EXTRACT(YEAR FROM ts)`). */
const FROM_SYNTAX_FUNCTIONS = new Set(["extract", "substring", "trim", "overlay", "position"]);

/** Keywords that can follow a table reference, i.e. are not a table alias. */
const NON_ALIAS_WORDS = new Set([
  "where", "join", "inner", "left", "right", "full", "cross", "natural", "on", "using",
  "group", "order", "having", "limit", "offset", "union", "intersect", "except", "window",
  "fetch", "for", "lateral", "tablesample", "with", "select", "and", "or", "as",
]);

const isName = (t: Token | undefined): t is Token => !!t && (t.type === "word" || t.type === "qident");
const isPunct = (t: Token | undefined, v: string) => !!t && t.type === "punct" && t.value === v;
const isWord = (t: Token | undefined, v: string) => !!t && t.type === "word" && t.value === v;

const fail = (error: string): ValidationResult => ({ ok: false, error });

/** Index of the parenthesis that closes the one at `open`, or -1. */
function matchingParen(tokens: Token[], open: number): number {
  let depth = 0;
  for (let i = open; i < tokens.length; i++) {
    if (isPunct(tokens[i], "(")) depth++;
    else if (isPunct(tokens[i], ")")) {
      depth--;
      if (depth === 0) return i;
    }
  }
  return -1;
}

/** Names defined in WITH clauses (`name AS (`, `name(cols) AS (`, `name AS [NOT] MATERIALIZED (`). */
function collectCteNames(tokens: Token[]): Set<string> {
  const names = new Set<string>();
  for (let i = 0; i < tokens.length; i++) {
    const t = tokens[i];
    if (!isName(t)) continue;
    let j = i + 1;
    if (isPunct(tokens[j], "(")) {
      const close = matchingParen(tokens, j);
      if (close === -1) continue;
      j = close + 1;
    }
    if (!isWord(tokens[j], "as")) continue;
    j++;
    if (isWord(tokens[j], "not")) j++;
    if (isWord(tokens[j], "materialized")) j++;
    if (isPunct(tokens[j], "(")) names.add(t.value);
  }
  return names;
}

/**
 * Validate a model-written query. On success returns the normalised SQL
 * (trailing semicolons removed) ready to be wrapped by the executor.
 */
export function validateSql(input: unknown, options: ValidatorOptions = {}): ValidationResult {
  const allowedTables = new Set((options.allowedTables ?? ALLOWED_TABLES).map((t) => t.toLowerCase()));
  const allowedSchemas = new Set((options.allowedSchemas ?? [DATA_SCHEMA]).map((s) => s.toLowerCase()));
  const maxLength = options.maxLength ?? MAX_SQL_LENGTH;

  if (typeof input !== "string") return fail("Query must be a string.");
  const sql = input.trim();
  if (sql.length === 0) return fail("Query is empty.");
  if (sql.length > maxLength) return fail(`Query is too long (${sql.length} chars, max ${maxLength}).`);
  if (sql.includes("\u0000")) return fail("Query contains a NUL character.");

  let tokens: Token[];
  try {
    tokens = tokenize(sql);
  } catch (e) {
    if (e instanceof SqlTokenizeError) return fail(`Could not parse query: ${e.message}.`);
    throw e;
  }

  if (tokens.some((t) => t.type === "comment")) {
    return fail("SQL comments are not allowed. Remove -- and /* */ comments and resend the query.");
  }

  // Single statement: semicolons only allowed at the very end.
  let end = tokens.length;
  while (end > 0 && isPunct(tokens[end - 1], ";")) end--;
  const normalizedSql = sql.slice(0, end < tokens.length ? (tokens[end] as Token).start : sql.length).trimEnd();
  tokens = tokens.slice(0, end);
  if (tokens.length === 0) return fail("Query is empty.");
  if (tokens.some((t) => isPunct(t, ";"))) {
    return fail("Only a single statement is allowed. Remove the extra statements and semicolons.");
  }

  if (tokens.some((t) => t.type === "param")) {
    return fail("Positional parameters ($1, $2, ...) are not supported. Inline literal values instead.");
  }

  const first = tokens.find((t) => !isPunct(t, "("));
  if (!first || first.type !== "word" || (first.value !== "select" && first.value !== "with")) {
    return fail("Only read-only queries are allowed: the query must start with SELECT or WITH.");
  }

  for (let i = 0; i < tokens.length; i++) {
    const t = tokens[i] as Token;
    const nameValue = t.type === "word" || t.type === "qident" ? t.value.toLowerCase() : null;

    if (t.type === "word" && FORBIDDEN_KEYWORDS.has(t.value)) {
      return fail(`Forbidden keyword "${t.value.toUpperCase()}". Only plain SELECT queries are allowed.`);
    }
    // Row-locking clauses: FOR UPDATE / FOR SHARE / FOR NO KEY UPDATE / FOR KEY SHARE
    if (isWord(t, "for") && ["update", "share", "no", "key"].some((w) => isWord(tokens[i + 1], w))) {
      return fail("Row-locking clauses (FOR UPDATE / FOR SHARE) are not allowed.");
    }
    if (nameValue !== null) {
      if (nameValue.startsWith("pg_") || nameValue === "information_schema") {
        return fail(
          `Access to system catalogs and pg_* functions ("${nameValue}") is not allowed. ` +
            "Use the list_tables and describe_table tools to inspect the schema.",
        );
      }
      if (FORBIDDEN_FUNCTIONS.has(nameValue) || nameValue.startsWith("lo_") || nameValue.startsWith("dblink")) {
        return fail(`Function "${nameValue}" is not allowed.`);
      }
    }
  }

  // Parentheses must balance (also keeps the executor's sub-select wrapper sound).
  let depth = 0;
  for (const t of tokens) {
    if (isPunct(t, "(")) depth++;
    if (isPunct(t, ")")) depth--;
    if (depth < 0) return fail("Unbalanced parentheses.");
  }
  if (depth !== 0) return fail("Unbalanced parentheses.");

  // Table allow-list: inspect every relation referenced after FROM / JOIN.
  const cteNames = collectCteNames(tokens);
  const referenced = new Set<string>();
  const errors: string[] = [];

  const checkRelationList = (startIndex: number) => {
    let j = startIndex;
    for (;;) {
      while (isWord(tokens[j], "only") || isWord(tokens[j], "lateral")) j++;
      const t = tokens[j];
      if (isPunct(t, "(")) {
        // Sub-select / VALUES: their own FROMs are checked by the main scan.
        // A parenthesised join list `( a JOIN b ON ... )` starts with a name.
        if (isName(tokens[j + 1]) && !["select", "with", "values"].includes(tokens[j + 1]!.value)) {
          checkRelationList(j + 1);
        }
        return;
      }
      if (!isName(t)) return;

      const parts = [t.value];
      while (isPunct(tokens[j + 1], ".") && isName(tokens[j + 2])) {
        parts.push(tokens[j + 2]!.value);
        j += 2;
      }
      const display = parts.join(".");

      if (isPunct(tokens[j + 1], "(")) {
        const fn = (parts[parts.length - 1] as string).toLowerCase();
        if (parts.length > 1 || !ALLOWED_TABLE_FUNCTIONS.has(fn)) {
          errors.push(`Function "${display}" is not allowed in FROM.`);
          return;
        }
        j = matchingParen(tokens, j + 1);
        if (j === -1) return;
      } else if (parts.length === 1) {
        const name = (parts[0] as string).toLowerCase();
        if (cteNames.has(parts[0] as string) || cteNames.has(name)) {
          // reference to a CTE defined in this query
        } else if (allowedTables.has(name)) {
          referenced.add(name);
        } else {
          errors.push(`Unknown or disallowed table "${display}".`);
          return;
        }
      } else if (parts.length === 2) {
        const [schema, table] = parts.map((p) => p.toLowerCase()) as [string, string];
        if (!allowedSchemas.has(schema)) {
          errors.push(`Schema "${parts[0]}" is not allowed. Only ${[...allowedSchemas].join(", ")} is readable.`);
          return;
        }
        if (!allowedTables.has(table)) {
          errors.push(`Unknown or disallowed table "${display}".`);
          return;
        }
        referenced.add(table);
      } else {
        errors.push(`Table reference "${display}" has too many parts; use table or schema.table.`);
        return;
      }

      // Optional alias, optional column-alias list, then maybe ", next_relation".
      let k = j + 1;
      if (isWord(tokens[k], "as")) k++;
      if (tokens[k]?.type === "qident" || (tokens[k]?.type === "word" && !NON_ALIAS_WORDS.has(tokens[k]!.value))) {
        k++;
      }
      if (isPunct(tokens[k], "(")) {
        const close = matchingParen(tokens, k);
        if (close === -1) return;
        k = close + 1;
      }
      if (isPunct(tokens[k], ",")) {
        j = k + 1;
        continue;
      }
      return;
    }
  };

  const parenFunctions: (string | null)[] = [];
  for (let i = 0; i < tokens.length; i++) {
    const t = tokens[i] as Token;
    if (isPunct(t, "(")) {
      const prev = tokens[i - 1];
      parenFunctions.push(isName(prev) ? prev.value.toLowerCase() : null);
      continue;
    }
    if (isPunct(t, ")")) {
      parenFunctions.pop();
      continue;
    }
    if (isWord(t, "from")) {
      const enclosing = parenFunctions[parenFunctions.length - 1];
      if (enclosing && FROM_SYNTAX_FUNCTIONS.has(enclosing)) continue; // EXTRACT(x FROM y)
      if (isWord(tokens[i - 1], "distinct") && (isWord(tokens[i - 2], "is") || isWord(tokens[i - 2], "not"))) {
        continue; // IS [NOT] DISTINCT FROM
      }
      checkRelationList(i + 1);
    } else if (isWord(t, "join")) {
      checkRelationList(i + 1);
    }
    if (errors.length > 0) break;
  }

  if (errors.length > 0) {
    return fail(`${errors[0]} Allowed tables: ${[...allowedTables].join(", ")}.`);
  }

  return { ok: true, sql: normalizedSql, tables: [...referenced].sort() };
}
