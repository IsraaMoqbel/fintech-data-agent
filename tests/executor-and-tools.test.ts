import { beforeEach, describe, expect, it } from "vitest";
import { createSchemaCache, executeTool, MAX_ROWS_FOR_MODEL, type ToolContext } from "../src/lib/agent/tools";
import {
  QueryExecutionError,
  QueryRejectedError,
  columnType,
  normalizeCell,
  runReadOnlyQuery,
} from "../src/lib/sql/executor";
import { FakeDatabase, OID, field } from "./helpers/fake-db";

const opts = { maxRows: 3, timeoutMs: 1500 };

describe("runReadOnlyQuery", () => {
  let db: FakeDatabase;

  beforeEach(() => {
    db = new FakeDatabase().on(/agent_query/, () => ({
      fields: [field("status", OID.TEXT), field("n", OID.INT8)],
      rows: [
        ["completed", 10],
        ["failed", 2],
      ],
    }));
  });

  it("runs inside a READ ONLY transaction with a statement timeout and always rolls back", async () => {
    await runReadOnlyQuery(db, "SELECT status, count(*) AS n FROM transactions GROUP BY 1;", opts);
    expect(db.log[0]).toBe("BEGIN TRANSACTION READ ONLY");
    expect(db.log).toContain("SET LOCAL statement_timeout = 1500");
    expect(db.log).toContain("SET LOCAL TimeZone = 'UTC'");
    expect(db.log[db.log.length - 1]).toBe("ROLLBACK");
    expect(db.released).toEqual([false]);
  });

  it("wraps the query in a sub-select with a hard LIMIT of maxRows + 1", async () => {
    await runReadOnlyQuery(db, "SELECT status, count(*) AS n FROM transactions GROUP BY 1;", opts);
    const wrapped = db.log.find((q) => q.includes("agent_query"));
    expect(wrapped).toBe(
      "SELECT * FROM (\nSELECT status, count(*) AS n FROM transactions GROUP BY 1\n) AS agent_query LIMIT 4",
    );
  });

  it("returns typed columns and normalised rows", async () => {
    const { result } = await runReadOnlyQuery(db, "SELECT status, count(*) AS n FROM transactions GROUP BY 1", opts);
    expect(result.columns).toEqual([
      { name: "status", type: "text" },
      { name: "n", type: "number" },
    ]);
    expect(result.rows).toEqual([
      ["completed", 10],
      ["failed", 2],
    ]);
    expect(result.truncated).toBe(false);
    expect(result.rowCount).toBe(2);
  });

  it("flags truncation when the database returns more than maxRows", async () => {
    const big = new FakeDatabase().on(/agent_query/, () => ({
      fields: [field("id", OID.INT4)],
      rows: [[1], [2], [3], [4]],
    }));
    const { result } = await runReadOnlyQuery(big, "SELECT id FROM customers", opts);
    expect(result.rowCount).toBe(3);
    expect(result.truncated).toBe(true);
  });

  it("rejects unsafe SQL before touching the database", async () => {
    await expect(runReadOnlyQuery(db, "DELETE FROM transactions", opts)).rejects.toThrow(QueryRejectedError);
    expect(db.log).toHaveLength(0);
  });

  it("maps statement timeouts to a helpful error and still rolls back", async () => {
    const slow = new FakeDatabase().on(/agent_query/, () => {
      throw Object.assign(new Error("canceling statement due to statement timeout"), { code: "57014" });
    });
    await expect(runReadOnlyQuery(slow, "SELECT 1", opts)).rejects.toThrow(/statement timeout/);
    expect(slow.log[slow.log.length - 1]).toBe("ROLLBACK");
  });

  it("passes database errors through with hint and position", async () => {
    const bad = new FakeDatabase().on(/agent_query/, () => {
      throw Object.assign(new Error('column "amount_usd" does not exist'), {
        code: "42703",
        hint: 'Perhaps you meant "amount".',
        position: "8",
      });
    });
    const p = runReadOnlyQuery(bad, "SELECT amount_usd FROM transactions", opts);
    await expect(p).rejects.toThrow(QueryExecutionError);
    await expect(runReadOnlyQuery(bad, "SELECT amount_usd FROM transactions", opts)).rejects.toThrow(
      /does not exist Hint: Perhaps you meant "amount"\. \(at character 8\)/,
    );
  });
});

describe("column typing and cell normalisation", () => {
  it("maps Postgres OIDs to UI column types", () => {
    expect(columnType(OID.NUMERIC)).toBe("number");
    expect(columnType(OID.INT8)).toBe("number");
    expect(columnType(OID.DATE)).toBe("date");
    expect(columnType(OID.TIMESTAMPTZ)).toBe("date");
    expect(columnType(OID.TEXT)).toBe("text");
    expect(columnType(16)).toBe("boolean");
    expect(columnType(99999)).toBe("other");
  });

  it("normalises values to JSON-safe cells", () => {
    expect(normalizeCell(undefined)).toBeNull();
    expect(normalizeCell("12.50")).toBe("12.50");
    expect(normalizeCell(BigInt(5))).toBe("5");
    expect(normalizeCell(new Date("2026-03-01T00:00:00Z"))).toBe("2026-03-01T00:00:00.000Z");
    expect(normalizeCell({ a: 1 })).toBe('{"a":1}');
    expect(normalizeCell(Number.NaN)).toBe("NaN");
  });
});

describe("agent tools", () => {
  const makeCtx = (db: FakeDatabase): ToolContext => ({
    db,
    maxRows: 200,
    timeoutMs: 1000,
    lastQuery: null,
    chart: null,
  });

  it("list_tables only returns allow-listed tables", async () => {
    const db = new FakeDatabase().on(/pg_class/, () => ({
      fields: [],
      rows: [
        { table_name: "transactions", description: "Card payments", approx_rows: 4000 },
        { table_name: "internal_audit", description: "should not leak", approx_rows: 1 },
      ],
    }));
    const out = await executeTool("list_tables", {}, makeCtx(db));
    expect(out.isError).toBe(false);
    const payload = JSON.parse(out.content);
    expect(payload.tables).toEqual([{ name: "transactions", description: "Card payments", approx_rows: 4000 }]);
  });

  it("describe_table rejects tables outside the allow-list without querying", async () => {
    const db = new FakeDatabase();
    const out = await executeTool("describe_table", { table_name: "pg_authid" }, makeCtx(db));
    expect(out.isError).toBe(true);
    expect(out.content).toMatch(/Unknown table/);
    expect(db.log).toHaveLength(0);
  });

  it("describe_table hides unreadable (PII) columns and says so", async () => {
    const db = new FakeDatabase()
      .on(/pg_attribute/, () => ({
        fields: [],
        rows: [
          { name: "id", type: "integer", nullable: false, description: null, readable: true },
          { name: "full_name", type: "text", nullable: false, description: null, readable: true },
          { name: "email", type: "text", nullable: false, description: "PII", readable: false },
        ],
      }))
      .on(/pg_constraint/, () => ({ fields: [], rows: [{ definition: "PRIMARY KEY (id)" }] }))
      .on(/obj_description/, () => ({ fields: [], rows: [{ description: "People" }] }))
      .on(/FROM "finance"\."customers"/, (text) => {
        expect(text).not.toContain("email");
        return { fields: [], rows: [{ id: 1, full_name: "Test Person" }] };
      });
    const out = await executeTool("describe_table", { table_name: "Customers" }, makeCtx(db));
    expect(out.isError).toBe(false);
    const payload = JSON.parse(out.content);
    expect(payload.columns.map((c: { name: string }) => c.name)).toEqual(["id", "full_name"]);
    expect(payload.note).toMatch(/1 column\(s\) are restricted/);
    expect(payload.keys).toEqual(["PRIMARY KEY (id)"]);
  });

  it("caches schema lookups", async () => {
    let calls = 0;
    const db = new FakeDatabase().on(/pg_class/, () => {
      calls++;
      return { fields: [], rows: [] };
    });
    const ctx = { ...makeCtx(db), schemaCache: createSchemaCache() };
    await executeTool("list_tables", {}, ctx);
    await executeTool("list_tables", {}, ctx);
    expect(calls).toBe(1);
  });

  it("run_sql returns validator errors to the model as tool errors", async () => {
    const db = new FakeDatabase();
    const out = await executeTool("run_sql", { query: "DROP TABLE transactions" }, makeCtx(db));
    expect(out.isError).toBe(true);
    expect(out.content).toMatch(/^Query rejected by the safety validator/);
    expect(db.log).toHaveLength(0);
  });

  it("run_sql records the last result and trims what the model sees", async () => {
    const rows = Array.from({ length: 120 }, (_, i) => [i + 1]);
    const db = new FakeDatabase().on(/agent_query/, () => ({ fields: [field("id", OID.INT4)], rows }));
    const ctx = makeCtx(db);
    const out = await executeTool("run_sql", { query: "SELECT id FROM customers" }, ctx);
    expect(out.isError).toBe(false);
    expect(ctx.lastQuery?.result.rowCount).toBe(120);
    const payload = JSON.parse(out.content);
    expect(payload.rows).toHaveLength(MAX_ROWS_FOR_MODEL);
    expect(payload.note).toMatch(/first 50 of 120/);
  });

  it("render_chart validates against the last result", async () => {
    const db = new FakeDatabase().on(/agent_query/, () => ({
      fields: [field("month", OID.DATE), field("revenue", OID.NUMERIC)],
      rows: [
        ["2026-01-01", "10.50"],
        ["2026-02-01", "12.00"],
      ],
    }));
    const ctx = makeCtx(db);
    const before = await executeTool("render_chart", { type: "line", x: "month", y: ["revenue"] }, ctx);
    expect(before.isError).toBe(true);

    await executeTool("run_sql", { query: "SELECT month, revenue FROM transactions" }, ctx);
    const bad = await executeTool("render_chart", { type: "line", x: "month", y: ["profit"] }, ctx);
    expect(bad.isError).toBe(true);
    expect(bad.content).toMatch(/Available columns: month, revenue/);

    const good = await executeTool("render_chart", { type: "line", x: "month", y: ["revenue"] }, ctx);
    expect(good.isError).toBe(false);
    expect(ctx.chart).toEqual({ type: "line", x: "month", y: ["revenue"], seriesColumn: undefined, title: undefined });
  });

  it("returns an error for unknown tools", async () => {
    const out = await executeTool("drop_database", {}, makeCtx(new FakeDatabase()));
    expect(out.isError).toBe(true);
    expect(out.content).toMatch(/Unknown tool/);
  });
});
