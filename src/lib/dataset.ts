/**
 * Facts about the demo dataset shared by the seed generator, the SQL
 * allow-list and the agent's system prompt. Keeping them in one place means
 * the prompt can never drift from the data it describes.
 */

/** The only schema the agent may read from. */
export const DATA_SCHEMA = "finance";

/** Tables the agent may query. Anything else is rejected before it reaches Postgres. */
export const ALLOWED_TABLES = [
  "customers",
  "accounts",
  "merchant_categories",
  "merchants",
  "transactions",
  "fx_rates",
] as const;

export type AllowedTable = (typeof ALLOWED_TABLES)[number];

export const CURRENCIES = ["USD", "EUR", "GBP", "TRY"] as const;
export type Currency = (typeof CURRENCIES)[number];

/** First and last calendar day covered by transactions and FX rates (inclusive, UTC). */
export const DATA_START_DATE = "2025-01-01";
export const DATA_END_DATE = "2026-06-30";

/**
 * The dataset is a frozen snapshot, so relative dates ("last quarter") are
 * resolved against this fixed "today" instead of the wall clock. This keeps
 * answers and evals stable no matter when the project is run.
 */
export const AS_OF_DATE = "2026-07-01";

/** Seed used by `npm run db:generate-seed`. Changing it changes every number in the evals. */
export const DEFAULT_SEED = 42;
