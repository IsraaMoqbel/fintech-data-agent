import type { Cell, ColumnType, QueryResult } from "./sql/executor";

const MIDNIGHT_SUFFIX = /[ T]00:00:00(\.0+)?(Z|[+-]00(:?00)?)?$/;

/** Add thousands separators to a numeric string without going through a float. */
export function formatNumberString(value: string): string {
  const match = /^(-?)(\d+)(\.\d+)?$/.exec(value.trim());
  if (!match) return value;
  const [, sign, int, frac = ""] = match;
  return `${sign}${(int as string).replace(/\B(?=(\d{3})+(?!\d))/g, ",")}${frac}`;
}

/** Human-friendly cell text for the result table. Money strings keep their exact decimals. */
export function formatCell(value: Cell, type: ColumnType): string {
  if (value === null) return "—";
  if (typeof value === "boolean") return value ? "true" : "false";
  if (type === "number") {
    if (typeof value === "number") {
      return Number.isInteger(value) ? formatNumberString(String(value)) : value.toLocaleString("en-US", { maximumFractionDigits: 6 });
    }
    return formatNumberString(value);
  }
  if (type === "date" && typeof value === "string") return value.replace(MIDNIGHT_SUFFIX, "");
  return String(value);
}

/** Axis label for a chart category: month buckets shown as YYYY-MM. */
export function formatAxisLabel(value: unknown): string {
  const s = String(value ?? "");
  const monthBucket = /^(\d{4}-\d{2})-01([ T]00:00:00(\.0+)?(Z|[+-]00(:?00)?)?)?$/.exec(s);
  if (monthBucket) return monthBucket[1] as string;
  return s.replace(MIDNIGHT_SUFFIX, "");
}

/** Compact tick labels: 950, 1.2K, 3.4M. */
export function formatCompact(value: number): string {
  return new Intl.NumberFormat("en-US", { notation: "compact", maximumFractionDigits: 1 }).format(value);
}

function csvEscape(value: Cell): string {
  if (value === null) return "";
  const s = String(value);
  // Quote when needed; prefix formula-looking text so spreadsheets don't execute it.
  const safe = /^[=+\-@\t\r]/.test(s) && !/^-?\d/.test(s) ? `'${s}` : s;
  return /[",\n\r]/.test(safe) ? `"${safe.replace(/"/g, '""')}"` : safe;
}

export function toCsv(result: QueryResult): string {
  const header = result.columns.map((c) => csvEscape(c.name)).join(",");
  const lines = result.rows.map((row) => row.map(csvEscape).join(","));
  return [header, ...lines].join("\n");
}
