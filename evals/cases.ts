/**
 * Eval cases: natural-language questions with hand-written ground-truth SQL.
 * The agent passes a case when the result of its final query matches the
 * result of `expectedSql` (see compare.ts); the SQL text itself is never compared.
 *
 * Ground truth was checked against the committed seed (seed=42). If you change
 * the generator or the seed, re-check that each expected result is still
 * non-empty and unambiguous (no ties at a top-N boundary).
 */

export interface EvalCase {
  id: string;
  question: string;
  expectedSql: string;
  /** Row order matters (top-N / ranking questions). */
  ordered?: boolean;
  /** What the case is testing. */
  tests: string;
}

const USD_JOIN = "JOIN fx_rates fx ON fx.currency = t.currency AND fx.rate_date = t.created_at::date";

export const EVAL_CASES: EvalCase[] = [
  {
    id: "failed-count-march-2026",
    question: "How many transactions failed in March 2026?",
    tests: "status filter + date range",
    expectedSql: `
      SELECT count(*) FROM transactions
       WHERE status = 'failed' AND created_at >= '2026-03-01' AND created_at < '2026-04-01'`,
  },
  {
    id: "top5-categories-last-quarter-usd",
    question: "What were our top 5 merchant categories by spend last quarter?",
    tests: "relative date (as-of date), 3 joins, FX conversion, top-N",
    ordered: true,
    expectedSql: `
      SELECT mc.name, ROUND(SUM(t.amount * fx.rate_to_usd), 2) AS spend_usd
        FROM transactions t
        JOIN merchants m ON m.id = t.merchant_id
        JOIN merchant_categories mc ON mc.id = m.category_id
        ${USD_JOIN}
       WHERE t.status = 'completed' AND t.created_at >= '2026-04-01' AND t.created_at < '2026-07-01'
       GROUP BY mc.name ORDER BY spend_usd DESC LIMIT 5`,
  },
  {
    id: "customers-failed-over-1000-usd-march",
    question: "Which customers had failed transactions over $1,000 in March?",
    tests: "USD threshold via FX, month without year -> most recent, customer join",
    expectedSql: `
      SELECT DISTINCT c.full_name
        FROM transactions t
        JOIN accounts a ON a.id = t.account_id
        JOIN customers c ON c.id = a.customer_id
        ${USD_JOIN}
       WHERE t.status = 'failed' AND t.amount * fx.rate_to_usd > 1000
         AND t.created_at >= '2026-03-01' AND t.created_at < '2026-04-01'`,
  },
  {
    id: "monthly-eur-revenue-h1-2026",
    question: "Show monthly fee revenue from EUR transactions for the first half of 2026, in EUR.",
    tests: "revenue definition (fee_amount), currency filter, monthly buckets",
    expectedSql: `
      SELECT date_trunc('month', created_at) AS month, ROUND(SUM(fee_amount), 2) AS revenue_eur
        FROM transactions
       WHERE status = 'completed' AND currency = 'EUR'
         AND created_at >= '2026-01-01' AND created_at < '2026-07-01'
       GROUP BY 1 ORDER BY 1`,
  },
  {
    id: "highest-refund-rate-category-2025",
    question: "Which merchant category had the highest refund rate in 2025?",
    tests: "ratio metric, single-row answer",
    expectedSql: `
      SELECT mc.name
        FROM transactions t
        JOIN merchants m ON m.id = t.merchant_id
        JOIN merchant_categories mc ON mc.id = m.category_id
       WHERE t.created_at >= '2025-01-01' AND t.created_at < '2026-01-01'
       GROUP BY mc.name
       ORDER BY AVG((t.status = 'refunded')::int) DESC LIMIT 1`,
  },
  {
    id: "customers-per-country",
    question: "How many customers do we have in each country?",
    tests: "simple group by",
    expectedSql: `SELECT country, count(*) FROM customers GROUP BY country`,
  },
  {
    id: "avg-ticket-usd-by-segment-2025",
    question: "What was the average completed transaction amount in USD for each customer segment in 2025?",
    tests: "average with FX conversion, customer segment join",
    expectedSql: `
      SELECT c.segment, ROUND(AVG(t.amount * fx.rate_to_usd), 2) AS avg_amount_usd
        FROM transactions t
        JOIN accounts a ON a.id = t.account_id
        JOIN customers c ON c.id = a.customer_id
        ${USD_JOIN}
       WHERE t.status = 'completed' AND t.created_at >= '2025-01-01' AND t.created_at < '2026-01-01'
       GROUP BY c.segment`,
  },
  {
    id: "accounts-per-currency",
    question: "How many accounts are there in each currency?",
    tests: "simple group by on a second table",
    expectedSql: `SELECT currency, count(*) FROM accounts GROUP BY currency`,
  },
  {
    id: "busiest-month-2025",
    question: "Which month of 2025 had the most completed transactions, and how many were there?",
    tests: "monthly bucketing + argmax",
    expectedSql: `
      SELECT date_trunc('month', created_at) AS month, count(*) AS completed_transactions
        FROM transactions
       WHERE status = 'completed' AND created_at >= '2025-01-01' AND created_at < '2026-01-01'
       GROUP BY 1 ORDER BY 2 DESC LIMIT 1`,
  },
  {
    id: "top3-merchants-q1-2026-usd",
    question: "Who were the top 3 merchants by completed spend in USD in Q1 2026?",
    tests: "quarter range, FX, top-N ordering",
    ordered: true,
    expectedSql: `
      SELECT m.name, ROUND(SUM(t.amount * fx.rate_to_usd), 2) AS spend_usd
        FROM transactions t
        JOIN merchants m ON m.id = t.merchant_id
        ${USD_JOIN}
       WHERE t.status = 'completed' AND t.created_at >= '2026-01-01' AND t.created_at < '2026-04-01'
       GROUP BY m.name ORDER BY spend_usd DESC LIMIT 3`,
  },
  {
    id: "failure-reason-breakdown",
    question: "Break down all failed transactions by failure reason.",
    tests: "group by on a nullable column with a status filter",
    expectedSql: `
      SELECT failure_reason, count(*) FROM transactions WHERE status = 'failed' GROUP BY failure_reason`,
  },
  {
    id: "avg-eur-usd-rate-june-2026",
    question: "What was the average EUR to USD exchange rate in June 2026?",
    tests: "fx_rates semantics",
    expectedSql: `
      SELECT AVG(rate_to_usd) FROM fx_rates
       WHERE currency = 'EUR' AND rate_date >= '2026-06-01' AND rate_date < '2026-07-01'`,
  },
  {
    id: "customers-without-2026-activity",
    question: "How many customers made no transactions at all in 2026?",
    tests: "anti-join through accounts",
    expectedSql: `
      SELECT count(*) FROM customers c
       WHERE NOT EXISTS (
         SELECT 1 FROM accounts a JOIN transactions t ON t.account_id = a.id
          WHERE a.customer_id = c.id AND t.created_at >= '2026-01-01' AND t.created_at < '2027-01-01')`,
  },
  {
    id: "try-volume-last-quarter",
    question: "What was the total completed transaction volume in Turkish lira last quarter?",
    tests: "relative quarter, currency-specific sum (no conversion)",
    expectedSql: `
      SELECT ROUND(SUM(amount), 2) FROM transactions
       WHERE status = 'completed' AND currency = 'TRY'
         AND created_at >= '2026-04-01' AND created_at < '2026-07-01'`,
  },
  {
    id: "biggest-spender-2025-usd",
    question: "Who was our biggest customer by completed spend in USD in 2025?",
    tests: "per-customer aggregation across multiple currency accounts",
    expectedSql: `
      SELECT c.full_name
        FROM transactions t
        JOIN accounts a ON a.id = t.account_id
        JOIN customers c ON c.id = a.customer_id
        ${USD_JOIN}
       WHERE t.status = 'completed' AND t.created_at >= '2025-01-01' AND t.created_at < '2026-01-01'
       GROUP BY c.id, c.full_name ORDER BY SUM(t.amount * fx.rate_to_usd) DESC LIMIT 1`,
  },
];
