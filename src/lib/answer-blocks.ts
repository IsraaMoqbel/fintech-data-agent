/**
 * Splits the model's final answer into paragraphs and markdown tables.
 *
 * The system prompt asks for plain text, but models sometimes still write a GitHub-style table.
 * Rendering it as raw pipes looks broken, so tables are detected here and shown as real tables.
 * Everything else stays plain text (no HTML is ever produced from model output).
 */

export type AnswerBlock =
  | { kind: "paragraph"; text: string }
  | { kind: "table"; header: string[]; rows: string[][]; numeric: boolean[] };

const SEPARATOR_CELL = /^:?-{3,}:?$/;
const NUMERIC_CELL = /^[-+]?[$€£₺]?\s?[-+]?\d[\d,]*(\.\d+)?\s?%?$/;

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
          return values.length > 0 && values.every((v) => NUMERIC_CELL.test(v));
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
