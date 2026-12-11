# Fintech Data Agent

**Ask a finance question in plain English. An AI agent explores the database, writes SQL, runs it read-only, and
answers with the numbers, a chart and the exact query it used.**

![TypeScript strict](https://img.shields.io/badge/TypeScript-strict-3178C6?logo=typescript&logoColor=white)
![Next.js 16](https://img.shields.io/badge/Next.js-16-000000?logo=nextdotjs&logoColor=white)
![PostgreSQL 16](https://img.shields.io/badge/PostgreSQL-16-4169E1?logo=postgresql&logoColor=white)
![Claude API](https://img.shields.io/badge/LLM-Claude%20API-D97757)
![Evals 15/15](https://img.shields.io/badge/evals-15%2F15-2EA44F)
![Tests 195](https://img.shields.io/badge/tests-188%20unit%20%2B%207%20integration-2EA44F)
[![License MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

![The agent answers "Show monthly revenue in USD vs EUR for 2026": its steps, the answer, a bar chart, the result table and the SQL it ran](docs/screenshot.png)

<sub>One real, unedited run: three schema lookups, one query, one chart. 4 model calls, 11.9 s, 8,779 tokens.</sub>

## At a glance

| Number | What it means |
| --- | --- |
| **15/15** | eval questions answered correctly, scored by running the agent's SQL and comparing result sets with hand-written ground truth |
| **5 layers** | of SQL safety enforced in code: database role, validator, read-only transaction, tool limits, API limits |
| **195 tests** | 188 unit tests (no database, no API key needed) plus 7 integration tests against a real Postgres |
| **~5 s** | median time per eval question (range 2.8–7.4 s), about 5,600 tokens each |
| **5 runtime deps** | `next`, `react`, `react-dom`, `pg`, `recharts`. No LLM SDK: the Claude adapter is 242 lines over `fetch` |

## What this project demonstrates

- **Agent engineering.** A hand-written tool-calling loop with four tools, a step budget, a forced final answer when
  the budget runs out, and self-correction: validator and database errors go back to the model as tool results it
  can fix. See [`run-agent.ts`](src/lib/agent/run-agent.ts).
- **Safety for LLM-written SQL.** Every query is treated as hostile. Each layer holds on its own; none relies on the
  model behaving. See [Safety design](#safety-design).
- **Measuring, not guessing.** Execution-based evals caught a real failure mode (12/15). One prompt rule fixed it
  (15/15), and the rerun showed nothing else broke. See [Evals](#evals).
- **Working with the Claude API directly.** Prompt caching on the system prompt, retries that honour `retry-after`,
  timeouts, and thinking blocks kept intact across tool calls. See [`anthropic.ts`](src/lib/llm/anthropic.ts).
- **Product polish.** Live step-by-step progress over an NDJSON stream, charts, inspectable SQL, CSV export guarded
  against spreadsheet formula injection, deterministic demo data and a one-command Docker setup.

## Quick start

Requirements: Docker with Compose, and an [Anthropic API key](https://platform.claude.com).

```bash
cp .env.example .env          # then set ANTHROPIC_API_KEY
docker compose up --build
```

Open http://localhost:3000 and click an example question, or ask your own:

- "What were our top 5 merchant categories by spend last quarter?"
- "Which customers had failed transactions over $1,000 in March?"
- "How did the EUR to USD rate move over the last 12 months?"

Local development, configuration and tests are under [Running it](#running-it).

## How it works

```mermaid
flowchart LR
    U[Browser<br/>Next.js chat UI] -- "POST /api/ask" --> R[Route handler<br/>validation + rate limit]
    R -- "NDJSON event stream" --> U
    R --> A[Agent loop<br/>max N steps]
    A <-- "messages + tool calls" --> P[LLMProvider<br/>Anthropic Messages API]
    A --> T{Tools}
    T --> LT[list_tables /<br/>describe_table]
    T --> RS[run_sql]
    T --> RC[render_chart]
    RS --> V[SQL validator<br/>SELECT-only, allow-list]
    V --> X[Executor<br/>READ ONLY txn, timeout,<br/>LIMIT wrapper]
    LT --> X
    X --> DB[(PostgreSQL<br/>role: agent_reader)]
    E[Eval harness] --> A
    E -- "ground-truth SQL" --> X
```

How a question flows:

1. The UI posts the question to `/api/ask` and reads an NDJSON stream of events.
2. The agent loop sends the question, a system prompt (dataset facts, business definitions, the fixed "as-of"
   date) and four tool definitions to the model.
3. The model usually calls `list_tables` / `describe_table` first. Column comments in the database act as a small
   semantic layer ("Revenue = SUM(fee_amount) of completed transactions", how to convert currencies).
4. It calls `run_sql`; the query is validated, executed read-only, and the result (or the validator/database
   error) goes back to the model, which can fix its query and retry.
5. Optionally `render_chart` (checked against the last result's columns), then a short final answer.
6. The step budget is capped (`AGENT_MAX_STEPS`); when it runs out the model gets one last call with tools
   disabled so the user still gets an answer.

## Safety design

The model writes SQL, so the system assumes any query might be hostile or simply wrong. Each layer works on its
own; none relies on the model behaving.

| Layer | What it does | Where |
| --- | --- | --- |
| Database role | `agent_reader` has `SELECT` on the six dataset tables only, no access to `public`, no `TEMP`, and **no access to `customers.email`** (column-level grant). Server-side defaults: `default_transaction_read_only`, `statement_timeout=5s`, `lock_timeout`, `idle_in_transaction_session_timeout`, `search_path=finance`, `timezone=UTC`. | `db/init/03-agent-role.sh` |
| SQL validator | Lexer-based (understands strings, dollar quotes, quoted identifiers, nested comments). Allows one `SELECT`/`WITH` statement. Rejects DML/DDL keywords (including data-modifying CTEs and `SELECT INTO`), row locks, any comments, stacked statements, positional params, `pg_*`/`information_schema`, dangerous functions (`pg_sleep`, `dblink`, `query_to_xml`, `set_config`, `lo_*`...) and any table outside the allow-list. Error messages tell the model how to fix the query. | `src/lib/sql/validator.ts` |
| Executor | `BEGIN TRANSACTION READ ONLY`, `SET LOCAL statement_timeout`, always `ROLLBACK`. The query runs as `SELECT * FROM (<query>) AS agent_query LIMIT max+1`, so the row cap holds whatever the query says, and anything smuggled past the validator becomes a syntax error. | `src/lib/sql/executor.ts` |
| Tools | `describe_table` only accepts allow-listed tables and hides columns the role can't read. Only 50 rows go back to the model (the user sees up to `SQL_MAX_ROWS`). | `src/lib/agent/tools.ts` |
| API | Question length limits, per-IP rate limit, overall run timeout, abort on client disconnect. API keys only come from the environment. | `src/app/api/ask/route.ts` |
| Prompt (soft) | Tool output is treated as data, not instructions (prompt-injection hygiene); answers must only use numbers from query results. This is guidance for the model, not an enforced layer. | `src/lib/agent/system-prompt.ts` |

The integration tests (`tests/integration`) bypass the validator on purpose and check that the database still
refuses writes, DDL, temp tables and the PII column, and kills long statements.

## Evals

```bash
docker compose up -d db
npm run eval                                   # all 15 cases
npm run eval -- --case busiest-month-2025      # one case
npm run eval -- --concurrency 3 --min-pass-rate 0.8
```

**This calls the real model and needs `ANTHROPIC_API_KEY`** (roughly 15 questions × 3–6 model calls per run).

Each case in `evals/cases.ts` is a question plus hand-written ground-truth SQL. The harness runs the agent, takes
the result of its final query and compares it with the ground truth's result (`evals/compare.ts`):

- result sets are compared, never SQL text, so any correct query passes
- column names, column order and extra columns are ignored; row order only matters for ranking questions
- numbers match within 0.1% (rounding), text is case-insensitive, month buckets match in any common format

The script prints PASS/FAIL per case, the pass rate, average steps and token usage, and writes details to
`evals/results/latest.json`. `--min-pass-rate` makes it usable as a CI gate.

Latest run (2026-12-11, `claude-sonnet-5-5`, `--concurrency 3`):

```text
Pass rate: 15/15 (100.0%)  avg steps: 3.4  total tokens: 83,414
```

The first run scored 12/15: asked for a single top item ("which month had the most..."), the agent returned a
ranked list with runner-ups. One system-prompt rule (a single-item question ends with `LIMIT 1`; runner-ups come
from an earlier query) fixed all three without breaking other cases.

<details>
<summary>The 15 eval questions and what each one tests</summary>

| Question | Tests |
| --- | --- |
| How many transactions failed in March 2026? | status filter + date range |
| What were our top 5 merchant categories by spend last quarter? | relative date (as-of date), 3 joins, FX conversion, top-N |
| Which customers had failed transactions over $1,000 in March? | USD threshold via FX, month without year → most recent, customer join |
| Show monthly fee revenue from EUR transactions for the first half of 2026, in EUR. | revenue definition (`fee_amount`), currency filter, monthly buckets |
| Which merchant category had the highest refund rate in 2025? | ratio metric, single-row answer |
| How many customers do we have in each country? | simple group by |
| What was the average completed transaction amount in USD for each customer segment in 2025? | average with FX conversion, customer segment join |
| How many accounts are there in each currency? | simple group by on a second table |
| Which month of 2025 had the most completed transactions, and how many were there? | monthly bucketing + argmax |
| Who were the top 3 merchants by completed spend in USD in Q1 2026? | quarter range, FX, top-N ordering |
| Break down all failed transactions by failure reason. | group by on a nullable column with a status filter |
| What was the average EUR to USD exchange rate in June 2026? | `fx_rates` semantics |
| How many customers made no transactions at all in 2026? | anti-join through accounts |
| What was the total completed transaction volume in Turkish lira last quarter? | relative quarter, currency-specific sum (no conversion) |
| Who was our biggest customer by completed spend in USD in 2025? | per-customer aggregation across multiple currency accounts |

</details>

## The dataset

Synthetic card-payments data for a fictional multi-currency fintech, generated deterministically from a seed:

| Table | Rows | Notes |
| --- | --- | --- |
| `customers` | 400 | country, segment (retail / premium / business), email (restricted) |
| `accounts` | 586 | USD, EUR, GBP or TRY; current / savings / business |
| `merchant_categories` | 12 | with MCC codes |
| `merchants` | 60 | |
| `transactions` | 4,000 | Jan 2025 – Jun 2026, completed / failed / refunded, fee revenue, growth and seasonality |
| `fx_rates` | 2,184 | daily rate to USD per currency |

The snapshot's "today" is fixed at **2026-07-01**, so "last quarter" always means Q2 2026 and the eval answers
never drift with the calendar. `db/init/02-seed.sql` is generated by `npm run db:generate-seed`; a unit test fails
if the committed file and the generator ever disagree.

## Running it

### Docker

See [Quick start](#quick-start). On first start Postgres loads the schema, the seed data and the read-only role
from `db/init/`. To reset the database: `docker compose down -v`.

Without an API key the UI still loads, and asking a question shows a clear configuration error.
`GET /api/health` reports database status and whether a key is configured.

### Local development

Requirements: Node.js 22 (`.nvmrc`), Docker for Postgres.

```bash
npm install
cp .env.example .env          # set ANTHROPIC_API_KEY; DATABASE_URL already points at localhost
docker compose up -d db       # just the database
npm run dev                   # http://localhost:3000
```

### Configuration

| Variable | Default | Purpose |
| --- | --- | --- |
| `ANTHROPIC_API_KEY` | (none) | Required to ask questions and run evals |
| `ANTHROPIC_MODEL` | `claude-sonnet-5-5` | Any current Claude model id |
| `ANTHROPIC_EFFORT` | (model default) | Optional `low`/`medium`/`high`/`xhigh`/`max`; lower is faster per step |
| `LLM_PROVIDER` | `anthropic` | Provider behind the `LLMProvider` interface |
| `LLM_MAX_TOKENS` | `8192` | Max tokens per model call |
| `AGENT_MAX_STEPS` | `10` | Max model calls per question before a forced answer |
| `DATABASE_URL` | see `.env.example` | Connection string for the **read-only** `agent_reader` role |
| `SQL_STATEMENT_TIMEOUT_MS` | `5000` | Per-query timeout (on top of the role default) |
| `SQL_MAX_ROWS` | `200` | Row cap per query |
| `POSTGRES_PASSWORD`, `AGENT_DB_PASSWORD`, `POSTGRES_PORT`, `APP_PORT` | dev values | Docker Compose settings |

## Tests

```bash
npm test               # unit tests (validator, seed determinism, executor, tools, agent loop, provider, evals compare, UI utils)
npm run typecheck
npm run lint
```

The unit tests need no database and no API key: the database is an in-memory fake and the LLM is a scripted mock.
The validator suite alone has ~90 cases (allowed queries, hidden writes, comment tricks, catalog access, allow-list).

Integration tests against the real seeded database:

```bash
docker compose up -d db
TEST_DATABASE_URL=postgres://agent_reader:change-me-agent@localhost:5432/fintech npm run test:integration
```

The CI workflow (`.github/workflows/ci.yml`) runs type-check, lint, unit tests and `next build`, plus the
integration tests against a Postgres service container loaded from the same `db/init` files.

## Project structure

```text
src/
  app/                  Next.js App Router: page, layout, /api/ask (stream), /api/health
  components/           ChatApp, TurnCard, ResultTable, ResultChart
  lib/
    agent/              agent loop, tools, system prompt, event types
    llm/                LLMProvider interface + Anthropic adapter
    sql/                tokenizer, validator, read-only executor
    db/                 node-postgres pool behind a small interface
    seed/               seeded PRNG, reference data, generator, SQL writer
    answer-blocks.ts    parses markdown tables and **bold** in answers (rendered as React, never raw HTML)
    chart.ts, format.ts, turn-state.ts, ndjson.ts, rate-limit.ts, config.ts, dataset.ts
db/init/                schema, generated seed, read-only role (run by the postgres image)
evals/                  cases, result-set comparison, runner
tests/                  unit tests; tests/integration for the real database
scripts/                generate-seed.ts
docs/                   README screenshot
```

## Design decisions

- **Plain `fetch` instead of an SDK** for the model call: one small, fully tested adapter, and the agent loop
  depends only on the `LLMProvider` interface. Assistant turns are echoed back verbatim, which keeps model
  thinking blocks intact across tool calls.
- **Schema exploration through tools** rather than pasting the whole schema into the prompt: it scales to larger
  schemas and shows the agent reasoning in the UI. Metadata is cached in memory, so repeat lookups are free.
- **Database comments as the semantic layer**: definitions such as "revenue" live next to the columns they
  describe, and `describe_table` serves them to the model.
- **Money stays exact**: `NUMERIC` values travel as strings end to end; dates and timestamps are returned as UTC
  text so nothing shifts with the server's timezone.
- **A hand-written lexer instead of a full SQL parser**: no native dependency, and the validator is only one layer.
  It errs on the side of rejecting; a false positive costs the model one retry.

## What I'd do next

- **CSV upload**: let users load their own table into an isolated schema, generate column descriptions, and
  apply the same role and validator rules.
- **Auth and multi-tenancy**: sign-in, per-user rate limits and row-level security so each tenant only sees
  its own data.
- **Caching**: cache query results by normalised SQL, and reuse answers for repeated questions.
- **Arabic and English questions**: the model already answers in the question's language; next is an RTL
  layout, a bilingual glossary of business terms, and Arabic eval cases.
- **Follow-up questions** that keep conversation context, and streaming of the final answer token by token.
- **Observability**: traces per agent step and an eval trend over time, so model or prompt changes are measured
  before they ship.

## License

[MIT](LICENSE) © 2026 Israa Moqbel
