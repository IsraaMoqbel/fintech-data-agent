import { describe, expect, it } from "vitest";
import { EVAL_CASES } from "../evals/cases";
import { compareResultSets, normalizeValue } from "../evals/compare";
import { validateSql } from "../src/lib/sql/validator";

describe("normalizeValue", () => {
  it("treats numeric strings as numbers", () => {
    expect(normalizeValue("1234.50")).toBe(1234.5);
    expect(normalizeValue(" 42 ")).toBe(42);
  });

  it("collapses month representations to the first day", () => {
    expect(normalizeValue("2026-03")).toBe("2026-03-01");
    expect(normalizeValue("2026-03-01")).toBe("2026-03-01");
    expect(normalizeValue("2026-03-01 00:00:00+00")).toBe("2026-03-01");
    expect(normalizeValue("2026-03-01T00:00:00.000Z")).toBe("2026-03-01");
  });

  it("keeps non-midnight timestamps distinct", () => {
    expect(normalizeValue("2026-03-01 12:30:00+00")).toBe("2026-03-01 12:30:00+00");
  });

  it("lower-cases and trims text", () => {
    expect(normalizeValue("  Grace Evans ")).toBe("grace evans");
    expect(normalizeValue(true)).toBe("true");
    expect(normalizeValue(null)).toBeNull();
  });
});

describe("compareResultSets", () => {
  const expected = {
    columns: ["category", "spend_usd"],
    rows: [
      ["Airlines", "32859.11"],
      ["Hotels & Lodging", "24116.88"],
    ],
  };

  it("matches identical results", () => {
    expect(compareResultSets(expected, expected).match).toBe(true);
  });

  it("ignores column names, column order and extra columns", () => {
    const actual = {
      columns: ["n", "total", "name"],
      rows: [
        [120, 32859.1123, "airlines"],
        [80, 24116.88, "Hotels & Lodging"],
      ],
    };
    expect(compareResultSets(expected, actual).match).toBe(true);
  });

  it("ignores row order unless the case is ordered", () => {
    const swapped = { columns: expected.columns, rows: [expected.rows[1]!, expected.rows[0]!] };
    expect(compareResultSets(expected, swapped).match).toBe(true);
    expect(compareResultSets(expected, swapped, { ordered: true }).match).toBe(false);
  });

  it("tolerates rounding but not real differences", () => {
    const rounded = { columns: ["c", "s"], rows: [["Airlines", 32859], ["Hotels & Lodging", 24117]] };
    expect(compareResultSets(expected, rounded).match).toBe(true);
    const wrong = { columns: ["c", "s"], rows: [["Airlines", 30000], ["Hotels & Lodging", 24116.88]] };
    expect(compareResultSets(expected, wrong).match).toBe(false);
  });

  it("fails on different row counts with a clear reason", () => {
    const outcome = compareResultSets(expected, { columns: expected.columns, rows: [expected.rows[0]!] });
    expect(outcome).toEqual({ match: false, reason: "row count differs: expected 2, got 1" });
  });

  it("fails when an expected column is missing", () => {
    const outcome = compareResultSets(expected, {
      columns: ["category", "count"],
      rows: [
        ["Airlines", 1],
        ["Hotels & Lodging", 2],
      ],
    });
    expect(outcome.match).toBe(false);
    expect(outcome.reason).toMatch(/spend_usd/);
  });

  it("requires values to stay on the same row", () => {
    const misaligned = {
      columns: ["category", "spend"],
      rows: [
        ["Airlines", "24116.88"],
        ["Hotels & Lodging", "32859.11"],
      ],
    };
    expect(compareResultSets(expected, misaligned).match).toBe(false);
  });

  it("matches month buckets written differently", () => {
    const exp = { columns: ["month", "n"], rows: [["2025-12-01 00:00:00+00", 276]] };
    const act = { columns: ["month", "n"], rows: [["2025-12", 276]] };
    expect(compareResultSets(exp, act).match).toBe(true);
  });

  it("treats two empty results as equal", () => {
    expect(compareResultSets({ columns: ["a"], rows: [] }, { columns: ["b"], rows: [] }).match).toBe(true);
  });
});

describe("eval cases", () => {
  it("has about 15 cases with unique ids", () => {
    expect(EVAL_CASES.length).toBeGreaterThanOrEqual(12);
    expect(new Set(EVAL_CASES.map((c) => c.id)).size).toBe(EVAL_CASES.length);
  });

  it("uses ground-truth SQL that passes the same safety validator as the agent", () => {
    for (const c of EVAL_CASES) {
      const r = validateSql(c.expectedSql);
      if (!r.ok) throw new Error(`${c.id}: ${r.error}`);
    }
  });
});
