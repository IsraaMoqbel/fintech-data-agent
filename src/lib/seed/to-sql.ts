import { DATA_SCHEMA } from "../dataset";
import type { SeedData } from "./generate";

type Cell = string | number | null;

/** Escape a value for Postgres COPY text format. */
export function copyEscape(value: Cell): string {
  if (value === null) return "\\N";
  return String(value)
    .replace(/\\/g, "\\\\")
    .replace(/\t/g, "\\t")
    .replace(/\n/g, "\\n")
    .replace(/\r/g, "\\r");
}

function copyBlock(table: string, columns: string[], rows: Cell[][]): string {
  const header = `COPY ${DATA_SCHEMA}.${table} (${columns.join(", ")}) FROM stdin;`;
  const body = rows.map((r) => r.map(copyEscape).join("\t")).join("\n");
  return `${header}\n${body}\n\\.\n`;
}

/**
 * Render the dataset as a psql script (COPY ... FROM stdin blocks), suitable
 * for /docker-entrypoint-initdb.d. Output is a pure function of the data, so
 * the committed file can be checked for drift in tests.
 */
export function toSeedSql(data: SeedData, seed: number): string {
  const counts = [
    `merchant_categories=${data.merchantCategories.length}`,
    `merchants=${data.merchants.length}`,
    `customers=${data.customers.length}`,
    `accounts=${data.accounts.length}`,
    `transactions=${data.transactions.length}`,
    `fx_rates=${data.fxRates.length}`,
  ].join(", ");

  return [
    "-- GENERATED FILE - do not edit by hand.",
    "-- Regenerate with: npm run db:generate-seed",
    `-- Synthetic data, seed=${seed}. Rows: ${counts}`,
    "",
    "\\set ON_ERROR_STOP on",
    "SET client_encoding = 'UTF8';",
    "BEGIN;",
    "",
    copyBlock(
      "merchant_categories",
      ["id", "name", "mcc"],
      data.merchantCategories.map((r) => [r.id, r.name, r.mcc]),
    ),
    copyBlock(
      "merchants",
      ["id", "name", "category_id", "country"],
      data.merchants.map((r) => [r.id, r.name, r.category_id, r.country]),
    ),
    copyBlock(
      "customers",
      ["id", "full_name", "email", "country", "segment", "created_at"],
      data.customers.map((r) => [r.id, r.full_name, r.email, r.country, r.segment, r.created_at]),
    ),
    copyBlock(
      "accounts",
      ["id", "customer_id", "currency", "account_type", "opened_at"],
      data.accounts.map((r) => [r.id, r.customer_id, r.currency, r.account_type, r.opened_at]),
    ),
    copyBlock(
      "transactions",
      ["id", "account_id", "merchant_id", "amount", "currency", "fee_amount", "status", "failure_reason", "created_at"],
      data.transactions.map((r) => [
        r.id,
        r.account_id,
        r.merchant_id,
        r.amount,
        r.currency,
        r.fee_amount,
        r.status,
        r.failure_reason,
        r.created_at,
      ]),
    ),
    copyBlock(
      "fx_rates",
      ["rate_date", "currency", "rate_to_usd"],
      data.fxRates.map((r) => [r.rate_date, r.currency, r.rate_to_usd]),
    ),
    "COMMIT;",
    "",
    "-- Fresh planner statistics (also used by list_tables for approximate row counts).",
    `ANALYZE ${DATA_SCHEMA}.merchant_categories, ${DATA_SCHEMA}.merchants, ${DATA_SCHEMA}.customers, ${DATA_SCHEMA}.accounts, ${DATA_SCHEMA}.transactions, ${DATA_SCHEMA}.fx_rates;`,
    "",
  ].join("\n");
}
