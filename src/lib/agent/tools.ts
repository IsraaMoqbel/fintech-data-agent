import { validateChartSpec, type ChartSpec } from "../chart";
import { ALLOWED_TABLES, DATA_SCHEMA } from "../dataset";
import type { Database } from "../db/types";
import {
  QueryExecutionError,
  QueryRejectedError,
  runInternalQuery,
  runReadOnlyQuery,
  type QueryResult,
} from "../sql/executor";
import type { ToolDefinition } from "../llm/types";

/** Rows of a query result echoed back to the model (the UI always gets all of them). */
export const MAX_ROWS_FOR_MODEL = 50;

export const TOOL_DEFINITIONS: ToolDefinition[] = [
  {
    name: "list_tables",
    description:
      "List the tables you can query, with a one-line description and an approximate row count for each. " +
      "Call this first when you don't yet know which tables exist. Takes no arguments.",
    inputSchema: { type: "object", properties: {}, additionalProperties: false },
  },
  {
    name: "describe_table",
    description:
      "Describe one table: its columns (name, type, nullability, business description), primary and foreign keys, " +
      "and 3 sample rows. Column descriptions contain important definitions (e.g. what counts as revenue, how to " +
      "convert currencies), so read them before writing SQL against a table you haven't described yet.",
    inputSchema: {
      type: "object",
      properties: {
        table_name: {
          type: "string",
          description: `Table name without schema, one of: ${ALLOWED_TABLES.join(", ")}.`,
        },
      },
      required: ["table_name"],
      additionalProperties: false,
    },
  },
  {
    name: "run_sql",
    description:
      "Run ONE read-only PostgreSQL query (SELECT or WITH ... SELECT) and get the result as JSON. " +
      "No comments, no semicolon-separated statements, no writes, no system catalogs. " +
      `Results are capped at the configured row limit; you see at most ${MAX_ROWS_FOR_MODEL} rows, the user sees all. ` +
      "Errors from the safety validator or the database are returned so you can fix the query and retry. " +
      "The last successful query is what the user sees as the result table.",
    inputSchema: {
      type: "object",
      properties: {
        query: { type: "string", description: "A single PostgreSQL SELECT statement." },
      },
      required: ["query"],
      additionalProperties: false,
    },
  },
  {
    name: "render_chart",
    description:
      "Ask the UI to draw a chart of the LAST successful run_sql result. Use 'line' for time series and 'bar' for " +
      "comparing categories. Columns must exist in that result and y columns must be numeric. For long-format data " +
      "(e.g. month, currency, revenue) set series_column to the column whose values become separate lines/bars " +
      "(max 4 series). Don't chart single values.",
    inputSchema: {
      type: "object",
      properties: {
        type: { type: "string", enum: ["bar", "line"] },
        x: { type: "string", description: "Column for the x-axis (category or date)." },
        y: {
          type: "array",
          items: { type: "string" },
          description: "One to four numeric columns to plot. Exactly one when series_column is set.",
        },
        series_column: {
          type: "string",
          description: "Optional. Column whose distinct values become separate series (long format).",
        },
        title: { type: "string", description: "Short chart title." },
      },
      required: ["type", "x", "y"],
      additionalProperties: false,
    },
  },
];

export interface SchemaCache {
  get(key: string): unknown;
  set(key: string, value: unknown): void;
}

/** Tiny TTL cache: schema metadata doesn't change while the app runs. */
export function createSchemaCache(ttlMs = 5 * 60_000): SchemaCache {
  const entries = new Map<string, { value: unknown; expires: number }>();
  return {
    get(key) {
      const e = entries.get(key);
      if (!e || e.expires < Date.now()) return undefined;
      return e.value;
    },
    set(key, value) {
      entries.set(key, { value, expires: Date.now() + ttlMs });
    },
  };
}

export interface QueryRecord {
  sql: string;
  result: QueryResult;
}

/** Per-run state shared by the tools. */
export interface ToolContext {
  db: Database;
  maxRows: number;
  timeoutMs: number;
  schemaCache?: SchemaCache;
  lastQuery: QueryRecord | null;
  chart: ChartSpec | null;
}

export interface ToolOutcome {
  content: string;
  isError: boolean;
  /** Set when run_sql succeeded. */
  query?: QueryRecord;
  /** Set when render_chart succeeded. */
  chart?: ChartSpec;
}

const ok = (payload: unknown): ToolOutcome => ({ content: JSON.stringify(payload), isError: false });
const err = (message: string): ToolOutcome => ({ content: message, isError: true });

const quoteIdent = (name: string) => `"${name.replace(/"/g, '""')}"`;

async function cached<T>(ctx: ToolContext, key: string, load: () => Promise<T>): Promise<T> {
  const hit = ctx.schemaCache?.get(key);
  if (hit !== undefined) return hit as T;
  const value = await load();
  ctx.schemaCache?.set(key, value);
  return value;
}

async function listTables(ctx: ToolContext): Promise<ToolOutcome> {
  const rows = await cached(ctx, "list_tables", () =>
    runInternalQuery<{ table_name: string; description: string | null; approx_rows: number | string }>(
      ctx.db,
      `SELECT c.relname AS table_name,
              obj_description(c.oid, 'pg_class') AS description,
              GREATEST(c.reltuples, 0)::bigint AS approx_rows
         FROM pg_catalog.pg_class c
         JOIN pg_catalog.pg_namespace n ON n.oid = c.relnamespace
        WHERE n.nspname = $1
          AND c.relkind IN ('r', 'v', 'm', 'p')
          AND has_any_column_privilege(c.oid, 'SELECT')
        ORDER BY c.relname`,
      [DATA_SCHEMA],
      ctx.timeoutMs,
    ),
  );
  const allowed = new Set<string>(ALLOWED_TABLES);
  const tables = rows
    .filter((r) => allowed.has(r.table_name))
    .map((r) => ({ name: r.table_name, description: r.description, approx_rows: Number(r.approx_rows) }));
  return ok({ schema: DATA_SCHEMA, tables });
}

async function describeTable(ctx: ToolContext, input: Record<string, unknown>): Promise<ToolOutcome> {
  const raw = input.table_name;
  if (typeof raw !== "string" || raw.trim() === "") return err("table_name is required.");
  const table = raw.trim().toLowerCase().replace(new RegExp(`^${DATA_SCHEMA}\\.`), "");
  if (!(ALLOWED_TABLES as readonly string[]).includes(table)) {
    return err(`Unknown table "${raw}". Available tables: ${ALLOWED_TABLES.join(", ")}.`);
  }

  const description = await cached(ctx, `describe:${table}`, async () => {
    const qualified = `${DATA_SCHEMA}.${table}`;
    const columns = await runInternalQuery<{
      name: string;
      type: string;
      nullable: boolean;
      description: string | null;
      readable: boolean;
    }>(
      ctx.db,
      `SELECT a.attname AS name,
              format_type(a.atttypid, a.atttypmod) AS type,
              NOT a.attnotnull AS nullable,
              col_description(a.attrelid, a.attnum) AS description,
              has_column_privilege(a.attrelid, a.attnum, 'SELECT') AS readable
         FROM pg_catalog.pg_attribute a
        WHERE a.attrelid = to_regclass($1)
          AND a.attnum > 0
          AND NOT a.attisdropped
        ORDER BY a.attnum`,
      [qualified],
      ctx.timeoutMs,
    );
    const keys = await runInternalQuery<{ definition: string }>(
      ctx.db,
      `SELECT pg_get_constraintdef(con.oid) AS definition
         FROM pg_catalog.pg_constraint con
        WHERE con.conrelid = to_regclass($1)
          AND con.contype IN ('p', 'f')
        ORDER BY con.contype DESC, con.conname`,
      [qualified],
      ctx.timeoutMs,
    );
    const tableComment = await runInternalQuery<{ description: string | null }>(
      ctx.db,
      `SELECT obj_description(to_regclass($1), 'pg_class') AS description`,
      [qualified],
      ctx.timeoutMs,
    );

    const readable = columns.filter((c) => c.readable);
    const hidden = columns.length - readable.length;
    let sampleRows: unknown[] = [];
    if (readable.length > 0) {
      const cols = readable.map((c) => quoteIdent(c.name)).join(", ");
      sampleRows = await runInternalQuery(
        ctx.db,
        `SELECT ${cols} FROM ${quoteIdent(DATA_SCHEMA)}.${quoteIdent(table)} ORDER BY 1 LIMIT 3`,
        [],
        ctx.timeoutMs,
      );
    }

    return {
      table: qualified,
      description: tableComment[0]?.description ?? null,
      columns: readable.map(({ name, type, nullable, description }) => ({ name, type, nullable, description })),
      keys: keys.map((k) => k.definition),
      sample_rows: sampleRows,
      ...(hidden > 0
        ? { note: `${hidden} column(s) are restricted (personal data) and cannot be queried.` }
        : {}),
    };
  });

  return ok(description);
}

async function runSql(ctx: ToolContext, input: Record<string, unknown>): Promise<ToolOutcome> {
  const query = input.query;
  if (typeof query !== "string" || query.trim() === "") return err("query is required.");
  try {
    const { sql, result } = await runReadOnlyQuery(ctx.db, query, {
      maxRows: ctx.maxRows,
      timeoutMs: ctx.timeoutMs,
    });
    const record = { sql, result };
    ctx.lastQuery = record;
    ctx.chart = null; // a chart always refers to the latest result

    const notes: string[] = [];
    if (result.truncated) {
      notes.push(`Result truncated to ${ctx.maxRows} rows. Aggregate or filter if you need complete results.`);
    }
    if (result.rowCount > MAX_ROWS_FOR_MODEL) {
      notes.push(`Showing you the first ${MAX_ROWS_FOR_MODEL} of ${result.rowCount} rows; the user sees all of them.`);
    }
    return {
      ...ok({
        columns: result.columns,
        rows: result.rows.slice(0, MAX_ROWS_FOR_MODEL),
        row_count: result.rowCount,
        truncated: result.truncated,
        ...(notes.length ? { note: notes.join(" ") } : {}),
      }),
      query: record,
    };
  } catch (e) {
    if (e instanceof QueryRejectedError) return err(`Query rejected by the safety validator: ${e.message}`);
    if (e instanceof QueryExecutionError) return err(`Database error: ${e.message}`);
    throw e;
  }
}

function renderChart(ctx: ToolContext, input: Record<string, unknown>): ToolOutcome {
  const check = validateChartSpec(input, ctx.lastQuery?.result ?? null);
  if (!check.ok) return err(`Chart not created: ${check.error}`);
  ctx.chart = check.spec;
  const { spec } = check;
  return {
    ...ok({
      status: "chart_ready",
      summary: `${spec.type} chart of ${spec.y.join(", ")} by ${spec.x}${spec.seriesColumn ? ` per ${spec.seriesColumn}` : ""}`,
    }),
    chart: spec,
  };
}

/** Dispatch a tool call. Unexpected failures become tool errors the model can see. */
export async function executeTool(
  name: string,
  input: Record<string, unknown>,
  ctx: ToolContext,
): Promise<ToolOutcome> {
  try {
    switch (name) {
      case "list_tables":
        return await listTables(ctx);
      case "describe_table":
        return await describeTable(ctx, input);
      case "run_sql":
        return await runSql(ctx, input);
      case "render_chart":
        return renderChart(ctx, input);
      default:
        return err(`Unknown tool "${name}". Available: ${TOOL_DEFINITIONS.map((t) => t.name).join(", ")}.`);
    }
  } catch (e) {
    return err(`Tool "${name}" failed: ${(e as Error).message}`);
  }
}
