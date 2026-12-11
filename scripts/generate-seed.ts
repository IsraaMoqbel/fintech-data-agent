/**
 * Regenerates db/init/02-seed.sql from the deterministic generator.
 *
 *   npm run db:generate-seed            # default seed
 *   npm run db:generate-seed -- --seed 7
 *
 * Postgres loads db/init/*.sql automatically the first time the docker volume
 * is created. After regenerating, run `docker compose down -v && docker compose up`.
 */
import { writeFileSync } from "node:fs";
import path from "node:path";
import { DEFAULT_SEED } from "../src/lib/dataset";
import { generateSeedData } from "../src/lib/seed/generate";
import { toSeedSql } from "../src/lib/seed/to-sql";

export const SEED_SQL_PATH = path.resolve(process.cwd(), "db/init/02-seed.sql");

function parseSeed(argv: string[]): number {
  const i = argv.indexOf("--seed");
  if (i === -1) return DEFAULT_SEED;
  const value = Number(argv[i + 1]);
  if (!Number.isInteger(value)) throw new Error("--seed must be an integer");
  return value;
}

const seed = parseSeed(process.argv.slice(2));
const data = generateSeedData({ seed });
writeFileSync(SEED_SQL_PATH, toSeedSql(data, seed), "utf8");

console.log(
  `Wrote ${path.relative(process.cwd(), SEED_SQL_PATH)} (seed=${seed}): ` +
    `${data.customers.length} customers, ${data.accounts.length} accounts, ` +
    `${data.transactions.length} transactions, ${data.fxRates.length} fx rates.`,
);
