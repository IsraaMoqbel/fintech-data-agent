import { describe, expect, it } from "vitest";
import type { RunMeta } from "../src/lib/agent/events";
import { formatAxisLabel, formatCell, formatNumberString, toCsv } from "../src/lib/format";
import { createNdjsonParser, encodeNdjson } from "../src/lib/ndjson";
import { createRateLimiter } from "../src/lib/rate-limit";
import type { QueryResult } from "../src/lib/sql/executor";
import { applyEvent, failTurn, newTurn } from "../src/lib/turn-state";

const meta = (stopReason: RunMeta["stopReason"]): RunMeta => ({
  model: "m",
  steps: 2,
  durationMs: 10,
  inputTokens: 1,
  outputTokens: 1,
  stopReason,
});

const result: QueryResult = {
  columns: [
    { name: "name", type: "text" },
    { name: "amount", type: "number" },
  ],
  rows: [
    ["Olive & Thyme", "1234567.50"],
    ['Say "hi", =cmd', null],
  ],
  rowCount: 2,
  truncated: false,
  durationMs: 4,
};

describe("NDJSON parser", () => {
  it("handles values split across chunks", () => {
    const seen: unknown[] = [];
    const parser = createNdjsonParser((v) => seen.push(v));
    const text = encodeNdjson({ a: 1 }) + encodeNdjson({ b: "x\ny" });
    parser.push(text.slice(0, 5));
    parser.push(text.slice(5, 12));
    parser.push(text.slice(12));
    parser.flush();
    expect(seen).toEqual([{ a: 1 }, { b: "x\ny" }]);
  });
});

describe("turn reducer", () => {
  it("adds and updates steps by id, keeping the original label", () => {
    let t = newTurn("1", "q");
    t = applyEvent(t, { type: "step", id: "s1", label: "Running query", state: "running" });
    t = applyEvent(t, { type: "step", id: "s1", label: "", state: "ok", detail: "3 rows" });
    expect(t.steps).toEqual([{ id: "s1", label: "Running query", state: "ok", detail: "3 rows" }]);
  });

  it("drops a stale chart when a newer query arrives", () => {
    let t = newTurn("1", "q");
    t = applyEvent(t, { type: "query", sql: "SELECT 1", result });
    t = applyEvent(t, { type: "chart", spec: { type: "bar", x: "name", y: ["amount"] } });
    expect(t.chart).toBeDefined();
    t = applyEvent(t, { type: "query", sql: "SELECT 2", result });
    expect(t.chart).toBeUndefined();
    expect(t.query?.sql).toBe("SELECT 2");
  });

  it("finishes cleanly or with an error", () => {
    let ok = applyEvent(newTurn("1", "q"), { type: "step", id: "s", label: "x", state: "running" });
    ok = applyEvent(ok, { type: "answer", text: "42" });
    ok = applyEvent(ok, { type: "done", meta: meta("answered") });
    expect(ok.status).toBe("done");
    expect(ok.steps[0]?.state).toBe("ok");

    let bad = applyEvent(newTurn("2", "q"), { type: "error", message: "boom" });
    bad = applyEvent(bad, { type: "done", meta: meta("error") });
    expect(bad.status).toBe("error");
    expect(bad.error).toBe("boom");

    const failed = failTurn(newTurn("3", "q"), "HTTP 503");
    expect(failed).toMatchObject({ status: "error", error: "HTTP 503" });
  });
});

describe("formatting", () => {
  it("adds thousands separators without float rounding", () => {
    expect(formatNumberString("1234567.50")).toBe("1,234,567.50");
    expect(formatNumberString("-1000")).toBe("-1,000");
    expect(formatNumberString("999")).toBe("999");
    expect(formatNumberString("12345678901234567890.12")).toBe("12,345,678,901,234,567,890.12");
  });

  it("formats cells by column type", () => {
    expect(formatCell(null, "text")).toBe("—");
    expect(formatCell(4000, "number")).toBe("4,000");
    expect(formatCell("2026-03-01 00:00:00+00", "date")).toBe("2026-03-01");
    expect(formatCell("2026-03-01 13:45:00+00", "date")).toBe("2026-03-01 13:45:00+00");
  });

  it("shows month buckets as YYYY-MM on chart axes", () => {
    expect(formatAxisLabel("2026-03-01 00:00:00+00")).toBe("2026-03");
    expect(formatAxisLabel("2026-03-01")).toBe("2026-03");
    expect(formatAxisLabel("2026-03-15")).toBe("2026-03-15");
    expect(formatAxisLabel("Airlines")).toBe("Airlines");
  });

  it("exports CSV with quoting and formula-injection protection", () => {
    expect(toCsv(result)).toBe('name,amount\nOlive & Thyme,1234567.50\n"Say ""hi"", =cmd",');
    const formula: QueryResult = { ...result, rows: [["=HYPERLINK(1)", "-5.00"]] };
    expect(toCsv(formula)).toBe("name,amount\n'=HYPERLINK(1),-5.00");
  });
});

describe("rate limiter", () => {
  it("allows up to the limit within the window, then recovers", () => {
    let now = 0;
    const limiter = createRateLimiter({ limit: 2, windowMs: 1000, now: () => now });
    expect(limiter.check("ip").allowed).toBe(true);
    expect(limiter.check("ip").allowed).toBe(true);
    const blocked = limiter.check("ip");
    expect(blocked.allowed).toBe(false);
    expect(blocked.retryAfterMs).toBe(1000);
    expect(limiter.check("other-ip").allowed).toBe(true);
    now = 1001;
    expect(limiter.check("ip").allowed).toBe(true);
  });
});
