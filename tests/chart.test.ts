import { describe, expect, it } from "vitest";
import { buildChartData, toNumber, validateChartSpec } from "../src/lib/chart";
import type { QueryResult } from "../src/lib/sql/executor";

const longFormat: QueryResult = {
  columns: [
    { name: "month", type: "date" },
    { name: "currency", type: "text" },
    { name: "revenue", type: "number" },
  ],
  rows: [
    ["2026-01-01", "USD", "100.50"],
    ["2026-01-01", "EUR", "80.00"],
    ["2026-02-01", "USD", "110.00"],
    ["2026-02-01", "EUR", null],
  ],
  rowCount: 4,
  truncated: false,
  durationMs: 3,
};

describe("toNumber", () => {
  it("parses numeric strings and rejects everything else", () => {
    expect(toNumber("12.50")).toBe(12.5);
    expect(toNumber("-3")).toBe(-3);
    expect(toNumber(7)).toBe(7);
    expect(toNumber("12,50")).toBeNull();
    expect(toNumber("2026-01-01")).toBeNull();
    expect(toNumber(null)).toBeNull();
  });
});

describe("validateChartSpec", () => {
  it("accepts a valid long-format spec", () => {
    const r = validateChartSpec(
      { type: "line", x: "month", y: ["revenue"], series_column: "currency", title: "Revenue" },
      longFormat,
    );
    expect(r).toEqual({
      ok: true,
      spec: { type: "line", x: "month", y: ["revenue"], seriesColumn: "currency", title: "Revenue" },
    });
  });

  it("accepts y as a single string", () => {
    const r = validateChartSpec({ type: "bar", x: "currency", y: "revenue" }, longFormat);
    expect(r.ok).toBe(true);
  });

  it("rejects unknown columns, non-numeric y and bad types", () => {
    expect(validateChartSpec({ type: "pie", x: "month", y: ["revenue"] }, longFormat).ok).toBe(false);
    expect(validateChartSpec({ type: "bar", x: "nope", y: ["revenue"] }, longFormat).ok).toBe(false);
    const nonNumeric = validateChartSpec({ type: "bar", x: "month", y: ["currency"] }, longFormat);
    expect(nonNumeric.ok === false && nonNumeric.error).toMatch(/not numeric/);
  });

  it("requires exactly one y column with series_column", () => {
    const r = validateChartSpec(
      { type: "line", x: "month", y: ["revenue", "revenue"], series_column: "currency" },
      longFormat,
    );
    expect(r.ok).toBe(false);
  });

  it("requires a previous result", () => {
    const r = validateChartSpec({ type: "bar", x: "a", y: ["b"] }, null);
    expect(r.ok === false && r.error).toMatch(/run_sql/);
  });
});

describe("buildChartData", () => {
  it("pivots long format into one series per value", () => {
    const data = buildChartData(longFormat, { type: "line", x: "month", y: ["revenue"], seriesColumn: "currency" });
    expect(data.series).toEqual(["USD", "EUR"]);
    expect(data.rows).toEqual([
      { month: "2026-01-01", USD: 100.5, EUR: 80 },
      { month: "2026-02-01", USD: 110, EUR: null },
    ]);
  });

  it("keeps wide format as-is with numeric values", () => {
    const wide: QueryResult = {
      ...longFormat,
      columns: [
        { name: "category", type: "text" },
        { name: "spend", type: "number" },
      ],
      rows: [
        ["Airlines", "10"],
        ["Fuel", "2.5"],
      ],
    };
    const data = buildChartData(wide, { type: "bar", x: "category", y: ["spend"] });
    expect(data).toEqual({
      xKey: "category",
      series: ["spend"],
      rows: [
        { category: "Airlines", spend: 10 },
        { category: "Fuel", spend: 2.5 },
      ],
    });
  });
});
