import { DATA_END_DATE, DATA_START_DATE, type Currency } from "../dataset";
import {
  CATEGORIES,
  COUNTRIES,
  FAILURE_REASONS,
  FIRST_NAMES,
  FX_PROFILES,
  LAST_NAMES,
  MONTH_SEASONALITY,
  type Segment,
} from "./reference-data";
import { Rng } from "./rng";

export type TransactionStatus = "completed" | "failed" | "refunded";
export type AccountType = "current" | "savings" | "business";

export interface MerchantCategoryRow {
  id: number;
  name: string;
  mcc: string;
}

export interface MerchantRow {
  id: number;
  name: string;
  category_id: number;
  country: string;
}

export interface CustomerRow {
  id: number;
  full_name: string;
  email: string;
  country: string;
  segment: Segment;
  created_at: string;
}

export interface AccountRow {
  id: number;
  customer_id: number;
  currency: Currency;
  account_type: AccountType;
  opened_at: string;
}

export interface TransactionRow {
  id: number;
  account_id: number;
  merchant_id: number;
  /** Decimal string, 2 dp, in the account's currency. */
  amount: string;
  currency: Currency;
  /** Decimal string, 2 dp. Non-zero only for completed transactions. */
  fee_amount: string;
  status: TransactionStatus;
  failure_reason: string | null;
  created_at: string;
}

export interface FxRateRow {
  rate_date: string;
  currency: Currency;
  /** Decimal string: USD value of one unit of `currency`. */
  rate_to_usd: string;
}

export interface SeedData {
  merchantCategories: MerchantCategoryRow[];
  merchants: MerchantRow[];
  customers: CustomerRow[];
  accounts: AccountRow[];
  transactions: TransactionRow[];
  fxRates: FxRateRow[];
}

export interface GenerateOptions {
  seed: number;
  customerCount?: number;
  /** Average transactions per month at the start of the period (before growth/seasonality). */
  baseMonthlyTransactions?: number;
}

const DAY_MS = 86_400_000;
const SEGMENT_ACTIVITY: Record<Segment, number> = { retail: 1, premium: 2, business: 2.5 };

const toMs = (isoDate: string) => Date.parse(`${isoDate}T00:00:00Z`);

/** `YYYY-MM-DD HH:MM:SS+00` — the text form Postgres prints for timestamptz in UTC. */
export function formatTimestamp(ms: number): string {
  return `${new Date(ms).toISOString().slice(0, 19).replace("T", " ")}+00`;
}

export function formatDate(ms: number): string {
  return new Date(ms).toISOString().slice(0, 10);
}

const money = (value: number) => (Math.round(value * 100) / 100).toFixed(2);

function asciiSlug(text: string): string {
  return text
    .replace(/ı/g, "i")
    .normalize("NFD")
    .replace(/[̀-ͯ]/g, "")
    .toLowerCase()
    .replace(/[^a-z]+/g, "");
}

function generateFxRates(rng: Rng): { rows: FxRateRow[]; lookup: Map<string, number> } {
  const rows: FxRateRow[] = [];
  const lookup = new Map<string, number>();
  const start = toMs(DATA_START_DATE);
  const end = toMs(DATA_END_DATE);
  const days = Math.round((end - start) / DAY_MS) + 1;

  const walks = Object.entries(FX_PROFILES).map(([currency, p]) => ({
    currency: currency as Currency,
    value: p.start,
    drift: Math.log(p.end / p.start) / days,
    vol: p.dailyVol,
  }));

  for (let d = 0; d < days; d++) {
    const date = formatDate(start + d * DAY_MS);
    rows.push({ rate_date: date, currency: "USD", rate_to_usd: "1.000000" });
    lookup.set(`${date}|USD`, 1);
    for (const walk of walks) {
      if (d > 0) walk.value *= Math.exp(walk.drift + rng.normal(0, walk.vol));
      const rate = Number(walk.value.toFixed(6));
      rows.push({ rate_date: date, currency: walk.currency, rate_to_usd: rate.toFixed(6) });
      lookup.set(`${date}|${walk.currency}`, rate);
    }
  }
  return { rows, lookup };
}

interface CustomerState {
  row: CustomerRow;
  activity: number;
  /** Customers can churn: no transactions on or after this instant. */
  churnedAtMs: number | null;
}

interface AccountState {
  row: AccountRow;
  openedMs: number;
  customer: CustomerState;
  transacts: boolean;
}

/**
 * Deterministically generate the whole dataset. Pure function of `seed`:
 * no clock, no I/O, no Math.random.
 */
export function generateSeedData(options: GenerateOptions): SeedData {
  const rng = new Rng(options.seed);
  const customerCount = options.customerCount ?? 400;
  const baseMonthly = options.baseMonthlyTransactions ?? 175;

  // --- Reference tables -----------------------------------------------------
  const merchantCategories: MerchantCategoryRow[] = CATEGORIES.map((c, i) => ({
    id: i + 1,
    name: c.name,
    mcc: c.mcc,
  }));

  const merchants: MerchantRow[] = [];
  const merchantsByCategory = new Map<number, MerchantRow[]>();
  CATEGORIES.forEach((category, ci) => {
    const list: MerchantRow[] = [];
    for (const name of category.merchants) {
      const row: MerchantRow = {
        id: merchants.length + 1,
        name,
        category_id: ci + 1,
        country: rng.weighted(
          COUNTRIES.map((c) => c.code),
          COUNTRIES.map((c) => c.weight),
        ),
      };
      merchants.push(row);
      list.push(row);
    }
    merchantsByCategory.set(ci + 1, list);
  });

  const { rows: fxRates, lookup: fx } = generateFxRates(rng);

  // --- Customers & accounts -------------------------------------------------
  const namePairs: [string, string][] = [];
  for (const first of FIRST_NAMES) for (const last of LAST_NAMES) namePairs.push([first, last]);
  rng.shuffle(namePairs);
  if (customerCount > namePairs.length) throw new Error("Not enough unique names for customerCount");

  const dataStartMs = toMs(DATA_START_DATE);
  const dataEndMs = toMs(DATA_END_DATE) + DAY_MS; // exclusive
  const historyStartMs = toMs("2023-01-01");
  const lastSignupMs = toMs("2026-03-31");

  const customers: CustomerState[] = [];
  const accounts: AccountState[] = [];

  for (let i = 0; i < customerCount; i++) {
    const [first, last] = namePairs[i] as [string, string];
    const country = rng.weighted(COUNTRIES, COUNTRIES.map((c) => c.weight));
    const segment = rng.weighted<Segment>(["retail", "premium", "business"], [70, 20, 10]);
    const createdMs = rng.chance(0.6)
      ? rng.float(historyStartMs, dataStartMs - DAY_MS)
      : rng.float(dataStartMs, lastSignupMs);
    const createdAt = Math.floor(createdMs / 1000) * 1000;

    const customer: CustomerState = {
      row: {
        id: i + 1,
        full_name: `${first} ${last}`,
        email: `${asciiSlug(first)}.${asciiSlug(last)}${i + 1}@example.com`,
        country: country.code,
        segment,
        created_at: formatTimestamp(createdAt),
      },
      activity: SEGMENT_ACTIVITY[segment] * Math.exp(rng.normal(0, 0.5)),
      churnedAtMs:
        createdAt < toMs("2025-10-01") && rng.chance(0.1)
          ? rng.float(Math.max(createdAt, dataStartMs) + 30 * DAY_MS, toMs("2025-12-31"))
          : null,
    };
    customers.push(customer);

    const addAccount = (currency: Currency, type: AccountType, openedMs: number, transacts: boolean) => {
      const opened = Math.floor(openedMs / 1000) * 1000;
      accounts.push({
        row: {
          id: accounts.length + 1,
          customer_id: customer.row.id,
          currency,
          account_type: type,
          opened_at: formatTimestamp(opened),
        },
        openedMs: opened,
        customer,
        transacts,
      });
    };

    addAccount(
      country.homeCurrency,
      segment === "business" ? "business" : "current",
      createdAt + rng.float(0, 3 * DAY_MS),
      true,
    );
    if (rng.chance(0.35)) {
      const second: Currency = country.homeCurrency === "USD" ? "EUR" : "USD";
      addAccount(second, "current", Math.min(createdAt + rng.float(5, 300) * DAY_MS, dataEndMs - 45 * DAY_MS), true);
    }
    if (rng.chance(0.1)) {
      addAccount(country.homeCurrency, "savings", createdAt + rng.float(1, 120) * DAY_MS, false);
    }
  }

  // --- Transactions -----------------------------------------------------------
  type Draft = { ms: number; row: Omit<TransactionRow, "id"> };
  const drafts: Draft[] = [];
  const spendingAccounts = accounts.filter((a) => a.transacts);
  const categoryIds = CATEGORIES.map((_, i) => i + 1);

  const startDate = new Date(dataStartMs);
  for (let m = 0; ; m++) {
    const monthStart = Date.UTC(startDate.getUTCFullYear(), startDate.getUTCMonth() + m, 1);
    if (monthStart >= dataEndMs) break;
    const monthEnd = Math.min(Date.UTC(startDate.getUTCFullYear(), startDate.getUTCMonth() + m + 1, 1), dataEndMs);
    const season = MONTH_SEASONALITY[new Date(monthStart).getUTCMonth()] as number;
    const count = Math.round(baseMonthly * Math.pow(1.025, m) * season * rng.normal(1, 0.04));

    const eligible = spendingAccounts.filter(
      (a) =>
        a.openedMs < monthEnd - DAY_MS &&
        (a.customer.churnedAtMs === null || a.customer.churnedAtMs > monthStart + DAY_MS),
    );
    const weights = eligible.map((a) => a.customer.activity);

    for (let t = 0; t < count; t++) {
      const account = rng.weighted(eligible, weights);
      const from = Math.max(monthStart, account.openedMs);
      const to = Math.min(monthEnd, account.customer.churnedAtMs ?? monthEnd);
      const ms = Math.floor(rng.float(from, to) / 1000) * 1000;

      const segment = account.customer.row.segment;
      const categoryId = rng.weighted(categoryIds, CATEGORIES.map((c) => c.weights[segment]));
      const category = CATEGORIES[categoryId - 1]!;
      const categoryMerchants = merchantsByCategory.get(categoryId)!;
      // Skewed so each category has a clear market leader.
      const merchant = rng.weighted(categoryMerchants, [5, 3, 2, 1.5, 1]);

      let usd = category.medianUsd * Math.exp(rng.normal(0, category.sigma));
      if (segment === "business") usd *= 1.8;
      usd = Math.max(usd, 1);

      const currency = account.row.currency;
      const rate = fx.get(`${formatDate(ms)}|${currency}`);
      if (rate === undefined) throw new Error(`Missing FX rate for ${formatDate(ms)} ${currency}`);
      const amount = Math.max(Math.round((usd / rate) * 100) / 100, 0.5);

      // Big tickets fail more often (limits, fraud screening).
      const failProbability = 0.035 + (usd > 1000 ? 0.25 : usd > 500 ? 0.08 : 0);
      let status: TransactionStatus = "completed";
      let failureReason: string | null = null;
      if (rng.chance(failProbability)) {
        status = "failed";
        failureReason = rng.weighted(
          FAILURE_REASONS,
          usd > 1000 ? [0.35, 0.15, 0.3, 0.2] : [0.45, 0.3, 0.1, 0.15],
        );
      } else if (rng.chance(category.refundRate)) {
        status = "refunded";
      }

      drafts.push({
        ms,
        row: {
          account_id: account.row.id,
          merchant_id: merchant.id,
          amount: amount.toFixed(2),
          currency,
          fee_amount: status === "completed" ? money(amount * category.feeRate) : "0.00",
          status,
          failure_reason: failureReason,
          created_at: formatTimestamp(ms),
        },
      });
    }
  }

  drafts.sort((a, b) => a.ms - b.ms || a.row.account_id - b.row.account_id);
  const transactions: TransactionRow[] = drafts.map((d, i) => ({ id: i + 1, ...d.row }));

  return {
    merchantCategories,
    merchants,
    customers: customers.map((c) => c.row),
    accounts: accounts.map((a) => a.row),
    transactions,
    fxRates,
  };
}
