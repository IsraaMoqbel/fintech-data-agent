import { createHash } from "node:crypto";
import { readFileSync } from "node:fs";
import path from "node:path";
import { describe, expect, it } from "vitest";
import { DATA_END_DATE, DATA_START_DATE, DEFAULT_SEED } from "../src/lib/dataset";
import { generateSeedData } from "../src/lib/seed/generate";
import { Rng } from "../src/lib/seed/rng";
import { copyEscape, toSeedSql } from "../src/lib/seed/to-sql";

const sha256 = (s: string) => createHash("sha256").update(s).digest("hex");

describe("Rng", () => {
  it("produces the same sequence for the same seed", () => {
    const a = new Rng(123);
    const b = new Rng(123);
    const seqA = Array.from({ length: 20 }, () => a.next());
    const seqB = Array.from({ length: 20 }, () => b.next());
    expect(seqA).toEqual(seqB);
  });

  it("produces different sequences for different seeds", () => {
    const a = new Rng(1);
    const b = new Rng(2);
    expect(a.next()).not.toBe(b.next());
  });

  it("keeps samples in range", () => {
    const rng = new Rng(7);
    for (let i = 0; i < 1000; i++) {
      const x = rng.next();
      expect(x >= 0 && x < 1).toBe(true);
      const n = rng.int(3, 5);
      expect(n >= 3 && n <= 5).toBe(true);
    }
  });

  it("respects weights roughly", () => {
    const rng = new Rng(99);
    let heavy = 0;
    for (let i = 0; i < 2000; i++) if (rng.weighted(["a", "b"], [9, 1]) === "a") heavy++;
    expect(heavy).toBeGreaterThan(1700);
    expect(heavy).toBeLessThan(1900);
  });
});

describe("generateSeedData", () => {
  const data = generateSeedData({ seed: DEFAULT_SEED });

  it("is deterministic for a given seed", () => {
    const again = generateSeedData({ seed: DEFAULT_SEED });
    expect(sha256(toSeedSql(again, DEFAULT_SEED))).toBe(sha256(toSeedSql(data, DEFAULT_SEED)));
  });

  it("changes when the seed changes", () => {
    const other = generateSeedData({ seed: DEFAULT_SEED + 1 });
    expect(other.transactions[0]).not.toEqual(data.transactions[0]);
  });

  it("generates a few thousand transactions and the expected reference data", () => {
    expect(data.merchantCategories).toHaveLength(12);
    expect(data.merchants).toHaveLength(60);
    expect(data.customers).toHaveLength(400);
    expect(data.transactions.length).toBeGreaterThan(3000);
    expect(data.transactions.length).toBeLessThan(6000);
  });

  it("has unique ids and referential integrity", () => {
    const ids = (rows: { id: number }[]) => new Set(rows.map((r) => r.id));
    const customerIds = ids(data.customers);
    const accountIds = ids(data.accounts);
    const merchantIds = ids(data.merchants);
    const categoryIds = ids(data.merchantCategories);
    expect(customerIds.size).toBe(data.customers.length);
    expect(ids(data.transactions).size).toBe(data.transactions.length);
    for (const a of data.accounts) expect(customerIds.has(a.customer_id)).toBe(true);
    for (const m of data.merchants) expect(categoryIds.has(m.category_id)).toBe(true);
    for (const t of data.transactions) {
      expect(accountIds.has(t.account_id)).toBe(true);
      expect(merchantIds.has(t.merchant_id)).toBe(true);
    }
  });

  it("keeps transactions inside the documented date range and after account opening", () => {
    const opened = new Map(data.accounts.map((a) => [a.id, a.opened_at]));
    const start = `${DATA_START_DATE} 00:00:00+00`;
    const end = `${DATA_END_DATE} 23:59:59+00`;
    for (const t of data.transactions) {
      expect(t.created_at >= start && t.created_at <= end).toBe(true);
      expect(t.created_at >= (opened.get(t.account_id) as string)).toBe(true);
    }
  });

  it("uses the account currency and consistent status fields", () => {
    const currency = new Map(data.accounts.map((a) => [a.id, a.currency]));
    const statuses = new Set<string>();
    for (const t of data.transactions) {
      statuses.add(t.status);
      expect(t.currency).toBe(currency.get(t.account_id));
      expect(Number(t.amount)).toBeGreaterThan(0);
      expect(t.amount).toMatch(/^\d+\.\d{2}$/);
      expect(t.failure_reason !== null).toBe(t.status === "failed");
      if (t.status !== "completed") expect(t.fee_amount).toBe("0.00");
    }
    expect([...statuses].sort()).toEqual(["completed", "failed", "refunded"]);
  });

  it("includes all four currencies and a daily FX row per currency", () => {
    const currencies = new Set(data.accounts.map((a) => a.currency));
    expect([...currencies].sort()).toEqual(["EUR", "GBP", "TRY", "USD"]);
    const days = new Set(data.fxRates.map((r) => r.rate_date));
    expect(data.fxRates.length).toBe(days.size * 4);
    expect(data.fxRates.filter((r) => r.currency === "USD").every((r) => r.rate_to_usd === "1.000000")).toBe(true);
  });

  it("has unique customer names and emails (so 'which customers' answers are unambiguous)", () => {
    expect(new Set(data.customers.map((c) => c.full_name)).size).toBe(data.customers.length);
    expect(new Set(data.customers.map((c) => c.email)).size).toBe(data.customers.length);
    for (const c of data.customers) expect(c.email).toMatch(/^[a-z]+\.[a-z]+\d+@example\.com$/);
  });
});

describe("seed SQL", () => {
  it("escapes COPY special characters", () => {
    expect(copyEscape(null)).toBe("\\N");
    expect(copyEscape("a\tb\nc\\d")).toBe("a\\tb\\nc\\\\d");
    expect(copyEscape(12)).toBe("12");
  });

  it("matches the committed db/init/02-seed.sql (run `npm run db:generate-seed` if this fails)", () => {
    const committed = readFileSync(path.resolve(process.cwd(), "db/init/02-seed.sql"), "utf8");
    const generated = toSeedSql(generateSeedData({ seed: DEFAULT_SEED }), DEFAULT_SEED);
    expect(sha256(committed)).toBe(sha256(generated));
  });
});
