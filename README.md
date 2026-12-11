# Fintech Data Agent

Ask plain-language questions about financial data and get answers computed with **safe, read-only SQL**.
An LLM agent explores the PostgreSQL schema, writes and runs queries through a guarded executor, and returns a
short answer, the SQL it ran, the result table and a chart when one helps.

> "What were our top 5 merchant categories by spend last quarter?"
> "Which customers had failed transactions over $1,000 in March?"
> "Show monthly revenue in USD vs EUR for 2026"

> **Screenshot:** _coming soon_ (question, step timeline, chart and result table).
<!-- Add docs/screenshot.png and replace the line above with: ![Fintech Data Agent UI](docs/screenshot.png) -->

## Highlights

- **Agent with tool calling**: `list_tables`, `describe_table`, `run_sql`, `render_chart`, behind a
  provider-neutral `LLMProvider` interface (Anthropic Messages API implemented with plain `fetch`).
- **Defence-in-depth SQL safety**: a dedicated read-only Postgres role with column-level grants, a lexer-based
  validator, READ ONLY transactions, statement timeouts and a hard row cap.
- **Evals**: 15 questions scored by comparing result sets against hand-written ground-truth SQL, with a pass rate.
- **Streaming UI**: progressive steps ("Exploring schema", "Running query"), answer, chart, table with CSV export,
  collapsible SQL.
- **Reproducible**: deterministic synthetic data (seeded PRNG, no downloads), one-command Docker setup, CI.

## Architecture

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
| Prompt | Tool output is treated as data, not instructions (prompt-injection hygiene); answers must only use numbers from query results. | `src/lib/agent/system-prompt.ts` |
| API | Question length limits, per-IP rate limit, overall run timeout, abort on client disconnect. API keys only come from the environment. | `src/app/api/ask/route.ts` |

The integration tests (`tests/integration`) bypass the validator on purpose and check that the database still
refuses writes, DDL, temp tables and the PII column, and kills long statements.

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

### Quick start (Docker)

Requirements: Docker with Compose, and an [Anthropic API key](https://platform.claude.com).

```bash
cp .env.example .env          # then set ANTHROPIC_API_KEY
docker compose up --build
```

Open http://localhost:3000. On first start Postgres loads the schema, the seed data and the read-only role from
`db/init/`. To reset the database: `docker compose down -v`.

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

CI (`.github/workflows/ci.yml`) runs type-check, lint, unit tests and `next build`, plus the integration tests
against a Postgres service container loaded from the same `db/init` files.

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

Cases cover relative dates ("last quarter"), FX conversion, the revenue definition, anti-joins, ratios and top-N
ordering. The script prints PASS/FAIL per case, the pass rate, average steps and token usage, and writes details to
`evals/results/latest.json`. `--min-pass-rate` makes it usable as a CI gate.

Latest run (2026-12-11, `claude-sonnet-5-5`, `--concurrency 3`):

```text
Pass rate: 15/15 (100.0%)  avg steps: 3.4  total tokens: 83,414
```

The first run scored 12/15: asked for a single top item ("which month had the most..."), the agent returned a
ranked list with runner-ups. One system-prompt rule (a single-item question ends with `LIMIT 1`; runner-ups come
from an earlier query) fixed all three without breaking other cases.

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
    chart.ts, format.ts, turn-state.ts, ndjson.ts, rate-limit.ts, config.ts, dataset.ts
db/init/                schema, generated seed, read-only role (run by the postgres image)
evals/                  cases, result-set comparison, runner
tests/                  unit tests; tests/integration for the real database
scripts/                generate-seed.ts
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
