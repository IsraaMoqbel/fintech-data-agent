import type { Cell, QueryResult } from "./sql/executor";

export type ChartType = "bar" | "line";

/** What the model asks for via render_chart. Columns refer to the last query result. */
export interface ChartSpec {
  type: ChartType;
  title?: string;
  /** Column used for the x-axis (category or time). */
  x: string;
  /** One or more numeric columns (wide format). */
  y: string[];
  /** Long format: one series per distinct value of this column (requires exactly one y column). */
  seriesColumn?: string;
}

export const MAX_CHART_SERIES = 4;
export const MAX_CHART_POINTS = 200;

export type ChartRow = Record<string, string | number | null>;

export interface ChartData {
  xKey: string;
  series: string[];
  rows: ChartRow[];
}

export function toNumber(value: Cell): number | null {
  if (typeof value === "number") return Number.isFinite(value) ? value : null;
  if (typeof value === "string" && value.trim() !== "" && /^-?\d+(\.\d+)?([eE][+-]?\d+)?$/.test(value.trim())) {
    return Number(value);
  }
  return null;
}

const asString = (v: unknown) => (typeof v === "string" ? v.trim() : "");

/**
 * Check a chart request from the model against the result it refers to.
 * Errors are phrased so the model can fix its call.
 */
export function validateChartSpec(
  input: unknown,
  result: QueryResult | null,
): { ok: true; spec: ChartSpec } | { ok: false; error: string } {
  if (!result) return { ok: false, error: "Run a query with run_sql before calling render_chart." };
  if (typeof input !== "object" || input === null) return { ok: false, error: "Chart spec must be an object." };
  const raw = input as Record<string, unknown>;

  const type = raw.type;
  if (type !== "bar" && type !== "line") return { ok: false, error: 'type must be "bar" or "line".' };

  const columns = result.columns.map((c) => c.name);
  const indexOf = (name: string) => columns.indexOf(name);
  const available = `Available columns: ${columns.join(", ")}.`;

  const x = asString(raw.x);
  if (!x || indexOf(x) === -1) return { ok: false, error: `x column "${x}" is not in the last result. ${available}` };

  const yRaw = Array.isArray(raw.y) ? raw.y : typeof raw.y === "string" ? [raw.y] : [];
  const y = yRaw.map(asString).filter(Boolean);
  if (y.length === 0) return { ok: false, error: `y must list at least one numeric column. ${available}` };
  if (y.length > MAX_CHART_SERIES) return { ok: false, error: `At most ${MAX_CHART_SERIES} y columns.` };
  for (const col of y) {
    const idx = indexOf(col);
    if (idx === -1) return { ok: false, error: `y column "${col}" is not in the last result. ${available}` };
    const numeric = result.rows.every((r) => r[idx] === null || toNumber(r[idx] as Cell) !== null);
    if (!numeric) return { ok: false, error: `y column "${col}" is not numeric.` };
  }

  const seriesColumn = asString(raw.series_column ?? raw.seriesColumn) || undefined;
  if (seriesColumn) {
    if (indexOf(seriesColumn) === -1) {
      return { ok: false, error: `series_column "${seriesColumn}" is not in the last result. ${available}` };
    }
    if (y.length !== 1) return { ok: false, error: "When series_column is set, y must contain exactly one column." };
    const distinct = new Set(result.rows.map((r) => String(r[indexOf(seriesColumn)])));
    if (distinct.size > MAX_CHART_SERIES) {
      return {
        ok: false,
        error: `series_column has ${distinct.size} distinct values; at most ${MAX_CHART_SERIES} series are readable. Filter or aggregate first.`,
      };
    }
  }

  if (result.rows.length === 0) return { ok: false, error: "The last result has no rows to chart." };
  if (result.rows.length > MAX_CHART_POINTS) {
    return { ok: false, error: `Too many rows to chart (${result.rows.length}); aggregate to at most ${MAX_CHART_POINTS}.` };
  }

  const title = asString(raw.title).slice(0, 120) || undefined;
  return { ok: true, spec: { type, x, y, seriesColumn, title } };
}

/** Turn a query result into the row objects Recharts expects (pivoting long format if needed). */
export function buildChartData(result: QueryResult, spec: ChartSpec): ChartData {
  const col = (name: string) => result.columns.findIndex((c) => c.name === name);
  const xIdx = col(spec.x);
  const xLabel = (v: Cell) => (v === null ? "(null)" : String(v));

  if (spec.seriesColumn) {
    const sIdx = col(spec.seriesColumn);
    const yIdx = col(spec.y[0] as string);
    const series: string[] = [];
    const byX = new Map<string, ChartRow>();
    for (const row of result.rows) {
      const x = xLabel(row[xIdx] as Cell);
      const s = String(row[sIdx]);
      if (!series.includes(s)) series.push(s);
      const point = byX.get(x) ?? { [spec.x]: x };
      point[s] = toNumber(row[yIdx] as Cell);
      byX.set(x, point);
    }
    return { xKey: spec.x, series, rows: [...byX.values()] };
  }

  const yIdx = spec.y.map(col);
  const rows = result.rows.map((row) => {
    const point: ChartRow = { [spec.x]: xLabel(row[xIdx] as Cell) };
    spec.y.forEach((name, i) => {
      point[name] = toNumber(row[yIdx[i] as number] as Cell);
    });
    return point;
  });
  return { xKey: spec.x, series: [...spec.y], rows };
}
