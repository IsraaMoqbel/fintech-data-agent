import { DATA_SCHEMA } from "../dataset";
import type { Database, DbConnection, RawField } from "../db/types";
import { validateSql, type ValidatorOptions } from "./validator";

export type ColumnType = "number" | "text" | "date" | "boolean" | "json" | "other";
export type Cell = string | number | boolean | null;

export interface QueryColumn {
  name: string;
  type: ColumnType;
}

export interface QueryResult {
  columns: QueryColumn[];
  rows: Cell[][];
  /** Rows returned (after the row cap). */
  rowCount: number;
  /** True when the query produced more rows than the cap. */
  truncated: boolean;
  durationMs: number;
}

export interface ExecuteOptions {
  maxRows: number;
  timeoutMs: number;
  validator?: ValidatorOptions;
}

/** The query never reached the database: the validator rejected it. */
export class QueryRejectedError extends Error {
  readonly kind = "rejected";
}

/** Postgres returned an error (syntax, unknown column, timeout, permission...). */
export class QueryExecutionError extends Error {
  readonly kind = "execution";
  constructor(
    message: string,
    readonly code?: string,
  ) {
    super(message);
  }
}

const NUMERIC_OIDS = new Set([20, 21, 23, 26, 700, 701, 790, 1700]);
const DATE_OIDS = new Set([1082, 1083, 1114, 1184, 1266]);
const TEXT_OIDS = new Set([18, 19, 25, 1042, 1043]);

export function columnType(oid: number): ColumnType {
  if (NUMERIC_OIDS.has(oid)) return "number";
  if (DATE_OIDS.has(oid)) return "date";
  if (TEXT_OIDS.has(oid)) return "text";
  if (oid === 16) return "boolean";
  if (oid === 114 || oid === 3802) return "json";
  return "other";
}

export function normalizeCell(value: unknown): Cell {
  if (value === null || value === undefined) return null;
  if (typeof value === "string" || typeof value === "boolean") return value;
  if (typeof value === "number") return Number.isFinite(value) ? value : String(value);
  if (typeof value === "bigint") return value.toString();
  if (value instanceof Date) return value.toISOString();
  if (typeof Buffer !== "undefined" && Buffer.isBuffer(value)) return "[binary]";
  return JSON.stringify(value);
}

function describeColumns(fields: RawField[]): QueryColumn[] {
  return fields.map((f) => ({ name: f.name, type: columnType(f.dataTypeID) }));
}

interface PgErrorLike {
  message?: string;
  code?: string;
  hint?: string;
  position?: string;
}

function toExecutionError(err: unknown, timeoutMs: number): QueryExecutionError {
  const e = (err ?? {}) as PgErrorLike;
  if (e.code === "57014") {
    return new QueryExecutionError(
      `Query cancelled after ${timeoutMs} ms (statement timeout). Simplify it, filter by date, or aggregate earlier.`,
      e.code,
    );
  }
  const parts = [e.message ?? String(err)];
  if (e.hint) parts.push(`Hint: ${e.hint}`);
  if (e.position) parts.push(`(at character ${e.position})`);
  return new QueryExecutionError(parts.join(" "), e.code);
}

/**
 * Run `fn` inside a READ ONLY transaction with a per-statement timeout, and
 * always roll back. These settings are applied on top of the role defaults,
 * so a misconfigured role still can't write or run forever.
 */
export async function withReadOnlyTransaction<T>(
  db: Database,
  timeoutMs: number,
  fn: (conn: DbConnection) => Promise<T>,
): Promise<T> {
  const timeout = Math.max(1, Math.floor(timeoutMs));
  const conn = await db.connect();
  let broken = false;
  try {
    await conn.query("BEGIN TRANSACTION READ ONLY");
    await conn.query(`SET LOCAL statement_timeout = ${timeout}`);
    await conn.query("SET LOCAL TimeZone = 'UTC'");
    await conn.query(`SET LOCAL search_path = ${DATA_SCHEMA}`);
    return await fn(conn);
  } finally {
    try {
      await conn.query("ROLLBACK");
    } catch {
      broken = true;
    }
    conn.release(broken);
  }
}

/**
 * Validate and execute a model-written query.
 *
 * The validated SQL is wrapped as a sub-select with a hard LIMIT of
 * maxRows + 1, so the row cap holds no matter what the query says, and any
 * statement smuggled past the validator becomes a syntax error.
 */
export async function runReadOnlyQuery(
  db: Database,
  sql: unknown,
  options: ExecuteOptions,
): Promise<{ sql: string; result: QueryResult }> {
  const validation = validateSql(sql, options.validator);
  if (!validation.ok) throw new QueryRejectedError(validation.error);

  const maxRows = Math.max(1, Math.floor(options.maxRows));
  const wrapped = `SELECT * FROM (\n${validation.sql}\n) AS agent_query LIMIT ${maxRows + 1}`;
  const started = Date.now();

  try {
    const raw = await withReadOnlyTransaction(db, options.timeoutMs, (conn) =>
      conn.query(wrapped, undefined, { rowMode: "array" }),
    );
    const allRows = raw.rows as unknown[][];
    const truncated = allRows.length > maxRows;
    const rows = allRows.slice(0, maxRows).map((r) => r.map(normalizeCell));
    return {
      sql: validation.sql,
      result: {
        columns: describeColumns(raw.fields),
        rows,
        rowCount: rows.length,
        truncated,
        durationMs: Date.now() - started,
      },
    };
  } catch (err) {
    if (err instanceof QueryRejectedError) throw err;
    throw toExecutionError(err, options.timeoutMs);
  }
}

/**
 * Run a fixed, trusted query written by this codebase (schema introspection).
 * Still read-only and time-limited, but not validated, because it needs
 * pg_catalog access that model-written SQL is denied.
 */
export async function runInternalQuery<T = Record<string, unknown>>(
  db: Database,
  text: string,
  values: unknown[],
  timeoutMs: number,
): Promise<T[]> {
  const raw = await withReadOnlyTransaction(db, timeoutMs, (conn) => conn.query(text, values));
  return raw.rows as T[];
}
