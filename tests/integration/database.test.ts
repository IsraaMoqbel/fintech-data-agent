/**
 * Integration tests against a real, seeded Postgres (docker compose or CI).
 * They prove the database-side defences hold even when the app-side
 * validator is bypassed. Skipped unless TEST_DATABASE_URL is set, e.g.
 *
 *   TEST_DATABASE_URL=postgres://agent_reader:change-me-agent@localhost:5432/fintech npm run test:integration
 */
import { afterAll, describe, expect, it } from "vitest";
import { executeTool, type ToolContext } from "../../src/lib/agent/tools";
import { createPgDatabase } from "../../src/lib/db/pg";
import { runReadOnlyQuery, withReadOnlyTransaction } from "../../src/lib/sql/executor";

const url = process.env.TEST_DATABASE_URL;

describe.skipIf(!url)("database integration (agent role)", () => {
  const db = createPgDatabase(url ?? "postgres://unused");
  afterAll(() => db.end());

  /** Run SQL directly on a pooled connection, deliberately skipping the validator. */
  async function raw(sql: string) {
    const conn = await db.connect();
    try {
      return await conn.query(sql);
    } finally {
      conn.release();
    }
  }

  it("has the seeded data", async () => {
    const { result } = await runReadOnlyQuery(db, "SELECT count(*) FROM transactions", {
      maxRows: 10,
      timeoutMs: 5000,
    });
    expect(Number(result.rows[0]?.[0])).toBeGreaterThan(3000);
  });

  it("cannot write, even outside the app's read-only transaction", async () => {
    await expect(raw("INSERT INTO merchant_categories (id, name, mcc) VALUES (999, 'x', '0000')")).rejects.toThrow(
      /read-only transaction/,
    );
    // Even after switching the session to read-write, grants still block writes.
    const conn = await db.connect();
    try {
      await conn.query("SET default_transaction_read_only = off");
      await expect(conn.query("DELETE FROM fx_rates")).rejects.toThrow(/permission denied/);
      await expect(conn.query("CREATE TEMP TABLE t (x int)")).rejects.toThrow(/permission denied/);
      await expect(conn.query("CREATE TABLE public.t (x int)")).rejects.toThrow(/permission denied/);
    } finally {
      conn.release(true); // discard the modified session
    }
  });

  it("cannot read the PII column", async () => {
    await expect(raw("SELECT email FROM customers LIMIT 1")).rejects.toThrow(/permission denied/);
    const { result } = await runReadOnlyQuery(db, "SELECT full_name, country FROM customers LIMIT 1", {
      maxRows: 1,
      timeoutMs: 5000,
    });
    expect(result.rowCount).toBe(1);
  });

  it("kills long-running statements", async () => {
    await expect(
      withReadOnlyTransaction(db, 300, (conn) => conn.query("SELECT pg_sleep(2)")),
    ).rejects.toThrow(/statement timeout/);
  });

  it("enforces the row cap via the sub-select wrapper", async () => {
    const { result } = await runReadOnlyQuery(db, "SELECT id FROM transactions ORDER BY id", {
      maxRows: 25,
      timeoutMs: 5000,
    });
    expect(result.rowCount).toBe(25);
    expect(result.truncated).toBe(true);
    expect(result.rows[0]).toEqual([1]);
  });

  it("returns dates and timestamps as stable UTC strings", async () => {
    const { result } = await runReadOnlyQuery(
      db,
      "SELECT f.rate_date, t.created_at FROM fx_rates f CROSS JOIN transactions t WHERE t.id = 1 ORDER BY f.rate_date LIMIT 1",
      { maxRows: 1, timeoutMs: 5000 },
    );
    expect(result.rows[0]?.[0]).toBe("2025-01-01");
    expect(String(result.rows[0]?.[1])).toMatch(/^2025-01-01 \d{2}:\d{2}:\d{2}\+00$/);
  });

  it("describe_table hides restricted columns", async () => {
    const ctx: ToolContext = { db, maxRows: 50, timeoutMs: 5000, lastQuery: null, chart: null };
    const out = await executeTool("describe_table", { table_name: "customers" }, ctx);
    expect(out.isError).toBe(false);
    const payload = JSON.parse(out.content);
    expect(payload.columns.map((c: { name: string }) => c.name)).not.toContain("email");
    expect(payload.note).toMatch(/restricted/);
  });
});
