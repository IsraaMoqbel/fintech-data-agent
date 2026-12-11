/**
 * Eval harness: runs every case in cases.ts through the real agent and the
 * real database, then compares result sets with the ground truth.
 *
 *   npm run eval                       # all cases
 *   npm run eval -- --case busiest-month-2025 --case accounts-per-currency
 *   npm run eval -- --concurrency 3 --min-pass-rate 0.8
 *
 * Needs ANTHROPIC_API_KEY (it calls the model) and DATABASE_URL (the seeded
 * Postgres from docker compose). Each full run makes roughly 15 x 3-6 model calls.
 */
import { existsSync, mkdirSync, writeFileSync } from "node:fs";
import path from "node:path";
import { runAgent } from "../src/lib/agent/run-agent";
import { createSchemaCache } from "../src/lib/agent/tools";
import { loadConfig } from "../src/lib/config";
import { createPgDatabase } from "../src/lib/db/pg";
import { createProvider } from "../src/lib/llm";
import { runReadOnlyQuery } from "../src/lib/sql/executor";
import { EVAL_CASES, type EvalCase } from "./cases";
import { compareResultSets } from "./compare";

interface CaseResult {
  id: string;
  question: string;
  pass: boolean;
  reason: string;
  steps: number;
  durationMs: number;
  inputTokens: number;
  outputTokens: number;
  agentSql: string | null;
  answer: string;
}

function parseArgs(argv: string[]) {
  const cases: string[] = [];
  let concurrency = 1;
  let minPassRate = 0;
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    const value = argv[i + 1];
    if (arg === "--case" && value) {
      cases.push(value);
      i++;
    } else if (arg === "--concurrency" && value) {
      concurrency = Math.max(1, Math.min(5, Number(value) || 1));
      i++;
    } else if (arg === "--min-pass-rate" && value) {
      minPassRate = Number(value);
      i++;
    }
  }
  return { cases, concurrency, minPassRate };
}

async function mapWithConcurrency<T, R>(items: T[], limit: number, fn: (item: T) => Promise<R>): Promise<R[]> {
  const results = new Array<R>(items.length);
  let next = 0;
  const workers = Array.from({ length: Math.min(limit, items.length) }, async () => {
    while (next < items.length) {
      const i = next++;
      results[i] = await fn(items[i] as T);
    }
  });
  await Promise.all(workers);
  return results;
}

async function main() {
  if (existsSync(".env")) process.loadEnvFile(".env");
  const config = loadConfig();
  const args = parseArgs(process.argv.slice(2));

  if (!config.llm.anthropicApiKey) {
    console.error(
      "ANTHROPIC_API_KEY is not set. The eval harness calls the real model, so it needs an API key.\n" +
        "Add it to .env (see .env.example) and run `npm run eval` again.",
    );
    process.exit(2);
  }
  if (!config.databaseUrl) {
    console.error("DATABASE_URL is not set. Start the database with `docker compose up -d db` and set DATABASE_URL.");
    process.exit(2);
  }

  const selected = args.cases.length ? EVAL_CASES.filter((c) => args.cases.includes(c.id)) : EVAL_CASES;
  if (selected.length === 0) {
    console.error(`No cases matched. Available: ${EVAL_CASES.map((c) => c.id).join(", ")}`);
    process.exit(2);
  }

  const db = createPgDatabase(config.databaseUrl);
  const provider = createProvider(config);
  const schemaCache = createSchemaCache();
  console.log(`Running ${selected.length} eval case(s) with ${provider.name}/${provider.model}...\n`);

  const runCase = async (c: EvalCase): Promise<CaseResult> => {
    const expected = await runReadOnlyQuery(db, c.expectedSql, { maxRows: 1000, timeoutMs: 15_000 });
    const run = await runAgent({
      question: c.question,
      provider,
      db,
      maxSteps: config.agent.maxSteps,
      maxRows: config.sql.maxRows,
      statementTimeoutMs: config.sql.statementTimeoutMs,
      schemaCache,
    });

    let pass = false;
    let reason: string;
    if (run.meta.stopReason === "error") {
      reason = "agent error";
    } else if (!run.query) {
      reason = "agent did not run a successful query";
    } else {
      const outcome = compareResultSets(
        { columns: expected.result.columns.map((col) => col.name), rows: expected.result.rows },
        { columns: run.query.result.columns.map((col) => col.name), rows: run.query.result.rows },
        { ordered: c.ordered },
      );
      pass = outcome.match;
      reason = outcome.reason;
    }

    const result: CaseResult = {
      id: c.id,
      question: c.question,
      pass,
      reason,
      steps: run.meta.steps,
      durationMs: run.meta.durationMs,
      inputTokens: run.meta.inputTokens,
      outputTokens: run.meta.outputTokens,
      agentSql: run.query?.sql ?? null,
      answer: run.answer,
    };
    console.log(
      `${pass ? "PASS" : "FAIL"}  ${c.id.padEnd(40)} ${String(run.meta.steps).padStart(2)} steps ` +
        `${(run.meta.durationMs / 1000).toFixed(1).padStart(5)}s${pass ? "" : `  (${reason})`}`,
    );
    return result;
  };

  const results = await mapWithConcurrency(selected, args.concurrency, runCase);
  await db.end();

  const passed = results.filter((r) => r.pass).length;
  const passRate = passed / results.length;
  const tokens = results.reduce((s, r) => s + r.inputTokens + r.outputTokens, 0);
  const avgSteps = results.reduce((s, r) => s + r.steps, 0) / results.length;

  console.log(
    `\nPass rate: ${passed}/${results.length} (${(passRate * 100).toFixed(1)}%)  ` +
      `avg steps: ${avgSteps.toFixed(1)}  total tokens: ${tokens.toLocaleString("en-US")}`,
  );

  const outDir = path.resolve(process.cwd(), "evals/results");
  mkdirSync(outDir, { recursive: true });
  const report = {
    model: `${provider.name}/${provider.model}`,
    ranAt: new Date().toISOString(),
    passRate,
    passed,
    total: results.length,
    results,
  };
  writeFileSync(path.join(outDir, "latest.json"), `${JSON.stringify(report, null, 2)}\n`);
  console.log(`Details: ${path.relative(process.cwd(), path.join(outDir, "latest.json"))}`);

  if (passRate < args.minPassRate) {
    console.error(`Pass rate below --min-pass-rate ${args.minPassRate}.`);
    process.exit(1);
  }
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
