/**
 * Splits the model's final answer into paragraphs and markdown tables, and `**bold**` spans
 * out of the text inside them.
 *
 * The system prompt asks for plain text, but models sometimes still write a GitHub-style table
 * or bold a key figure. Rendering those as raw pipes and asterisks looks broken, so they are
 * detected here and shown properly. This only produces data; the UI renders it as React text,
 * so no HTML is ever produced from model output.
 */

export type AnswerBlock =
  | { kind: "paragraph"; text: string }
  | { kind: "table"; header: string[]; rows: string[][]; numeric: boolean[] };

export interface InlineSegment {
  text: string;
  bold: boolean;
}

const SEPARATOR_CELL = /^:?-{3,}:?$/;
const NUMERIC_CELL = /^[-+]?[$€£₺]?\s?[-+]?\d[\d,]*(\.\d+)?\s?%?$/;
// `**text**` on one line, with no space just inside the markers (so `2 ** 3 ** 4` stays as is).
const BOLD = /\*\*(?=\S)([^\n]*?\S)\*\*/g;

/** Split `**bold**` spans out of a piece of answer text. Unmatched asterisks stay as text. */
export function parseInline(text: string): InlineSegment[] {
  const segments: InlineSegment[] = [];
  let last = 0;
  for (const match of text.matchAll(BOLD)) {
    if (match.index > last) segments.push({ text: text.slice(last, match.index), bold: false });
    segments.push({ text: match[1] as string, bold: true });
    last = match.index + match[0].length;
  }
  if (last < text.length) segments.push({ text: text.slice(last), bold: false });
  return segments;
}

const plainText = (text: string) =>
  parseInline(text)
    .map((s) => s.text)
    .join("");

function splitCells(line: string): string[] {
  let s = line.trim();
  if (s.startsWith("|")) s = s.slice(1);
  if (s.endsWith("|") && !s.endsWith("\\|")) s = s.slice(0, -1);
  return s.split(/(?<!\\)\|/).map((cell) => cell.trim().replace(/\\\|/g, "|"));
}

function isRow(line: string): boolean {
  return line.trim() !== "" && line.includes("|");
}

function separatorCells(line: string): string[] | null {
  if (!isRow(line)) return null;
  const cells = splitCells(line);
  return cells.length > 0 && cells.every((c) => SEPARATOR_CELL.test(c)) ? cells : null;
}

function fitToWidth(cells: string[], width: number): string[] {
  if (cells.length >= width) return cells.slice(0, width);
  return [...cells, ...Array<string>(width - cells.length).fill("")];
}

export function parseAnswer(text: string): AnswerBlock[] {
  const blocks: AnswerBlock[] = [];
  const lines = text.split(/\r?\n/);
  let paragraph: string[] = [];

  const flushParagraph = () => {
    const joined = paragraph.join("\n").trim();
    if (joined) blocks.push({ kind: "paragraph", text: joined });
    paragraph = [];
  };

  let i = 0;
  while (i < lines.length) {
    const line = lines[i] as string;
    const separator = i + 1 < lines.length ? separatorCells(lines[i + 1] as string) : null;

    if (isRow(line) && separator) {
      const header = splitCells(line);
      if (header.length === separator.length) {
        flushParagraph();
        const width = header.length;
        const rows: string[][] = [];
        i += 2;
        while (i < lines.length && isRow(lines[i] as string)) {
          rows.push(fitToWidth(splitCells(lines[i] as string), width));
          i++;
        }
        const numeric = header.map((_, col) => {
          const align = separator[col] as string;
          if (align.endsWith(":") && !align.startsWith(":")) return true;
          const values = rows.map((r) => r[col] as string).filter((v) => v !== "");
          return values.length > 0 && values.every((v) => NUMERIC_CELL.test(plainText(v)));
        });
        blocks.push({ kind: "table", header, rows, numeric });
        continue;
      }
    }

    if (line.trim() === "") flushParagraph();
    else paragraph.push(line);
    i++;
  }
  flushParagraph();
  return blocks;
}
