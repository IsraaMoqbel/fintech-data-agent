import { describe, expect, it } from "vitest";
import { parseAnswer, parseInline } from "../src/lib/answer-blocks";

describe("parseAnswer", () => {
  it("splits plain text into paragraphs on blank lines", () => {
    expect(parseAnswer("First line.\nSame paragraph.\n\n\nSecond.")).toEqual([
      { kind: "paragraph", text: "First line.\nSame paragraph." },
      { kind: "paragraph", text: "Second." },
    ]);
  });

  it("turns a markdown table into a table block (answer seen in the real app)", () => {
    const answer = [
      "Airlines led last quarter with $32,859.11 in spend. The rest of the top 5 were:",
      "",
      "| Rank | Category | Spend (USD) |",
      "|---|---|---|",
      "| 2 | Hotels & Lodging | $24,116.88 |",
      "| 3 | Electronics | $20,799.67 |",
      "",
      "These figures count completed transactions only.",
    ].join("\n");

    expect(parseAnswer(answer)).toEqual([
      { kind: "paragraph", text: "Airlines led last quarter with $32,859.11 in spend. The rest of the top 5 were:" },
      {
        kind: "table",
        header: ["Rank", "Category", "Spend (USD)"],
        rows: [
          ["2", "Hotels & Lodging", "$24,116.88"],
          ["3", "Electronics", "$20,799.67"],
        ],
        numeric: [true, false, true],
      },
      { kind: "paragraph", text: "These figures count completed transactions only." },
    ]);
  });

  it("detects a table that directly follows text without a blank line", () => {
    const blocks = parseAnswer("Top merchants:\n| Merchant | Share |\n| :--- | ---: |\n| Acme | 12.5% |\nDone.");
    expect(blocks.map((b) => b.kind)).toEqual(["paragraph", "table", "paragraph"]);
    expect(blocks[1]).toMatchObject({ header: ["Merchant", "Share"], numeric: [false, true] });
    expect(blocks[2]).toEqual({ kind: "paragraph", text: "Done." });
  });

  it("uses separator alignment, and pads or trims rows to the header width", () => {
    const [table] = parseAnswer("a | b\n--- | ---:\nx |\n1 | 2 | 3");
    expect(table).toEqual({
      kind: "table",
      header: ["a", "b"],
      rows: [
        ["x", ""],
        ["1", "2"],
      ],
      numeric: [false, true],
    });
  });

  it("keeps escaped pipes inside a cell", () => {
    const [table] = parseAnswer("| expr |\n|---|\n| a \\| b |");
    expect(table).toMatchObject({ rows: [["a | b"]] });
  });

  it("leaves text with pipes alone when there is no separator row", () => {
    expect(parseAnswer("Use a | b to pipe.\nNot a table.")).toEqual([
      { kind: "paragraph", text: "Use a | b to pipe.\nNot a table." },
    ]);
  });

  it("does not treat a header/separator width mismatch as a table", () => {
    expect(parseAnswer("| a | b |\n|---|")).toEqual([{ kind: "paragraph", text: "| a | b |\n|---|" }]);
  });

  it("still detects numeric columns when the model bolds a value", () => {
    const [table] = parseAnswer("| Category | Rate |\n|---|---|\n| **Clothing** | **4.84%** |\n| Airlines | 3.57% |");
    expect(table).toMatchObject({ numeric: [false, true] });
  });
});

describe("parseInline", () => {
  it("splits bold spans out of text (answer seen in the real app)", () => {
    expect(parseInline("**Clothing & Apparel** had the highest refund rate in 2025, at **4.84%**.")).toEqual([
      { text: "Clothing & Apparel", bold: true },
      { text: " had the highest refund rate in 2025, at ", bold: false },
      { text: "4.84%", bold: true },
      { text: ".", bold: false },
    ]);
  });

  it("returns plain text unchanged as one segment", () => {
    expect(parseInline("No formatting here.")).toEqual([{ text: "No formatting here.", bold: false }]);
    expect(parseInline("")).toEqual([]);
  });

  it("leaves unmatched or spaced-out asterisks as text", () => {
    expect(parseInline("a ** b")).toEqual([{ text: "a ** b", bold: false }]);
    expect(parseInline("2 ** 3 ** 4")).toEqual([{ text: "2 ** 3 ** 4", bold: false }]);
    expect(parseInline("****")).toEqual([{ text: "****", bold: false }]);
  });

  it("does not let a bold span cross a line break", () => {
    expect(parseInline("**start\nend**")).toEqual([{ text: "**start\nend**", bold: false }]);
  });
});
