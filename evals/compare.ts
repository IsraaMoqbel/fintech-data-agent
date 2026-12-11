/**
 * Execution-based comparison of query results (in the spirit of the Spider /
 * BIRD "execution accuracy" metric): two queries are equivalent if they return
 * the same data, regardless of how the SQL is written.
 *
 * Leniencies, all deliberate:
 * - column names and column order are ignored; extra columns in the agent's
 *   result are allowed (e.g. an added "count" next to the requested names)
 * - row order is ignored unless the case is marked `ordered`
 * - numbers match within a small tolerance (rounding to 2 dp vs full precision)
 * - strings are compared trimmed and case-insensitively
 * - dates are normalised: '2026-03', '2026-03-01' and '2026-03-01 00:00:00+00'
 *   are the same month bucket
 */

export type Cell = string | number | boolean | null;

export interface ResultSet {
  columns: string[];
  rows: Cell[][];
}

export interface CompareOptions {
  ordered?: boolean;
  /** Relative tolerance for numbers (default 0.001 = 0.1%). */
  relTolerance?: number;
  /** Absolute tolerance for numbers (default 0.01). */
  absTolerance?: number;
}

export interface CompareOutcome {
  match: boolean;
  reason: string;
}

type Norm = string | number | null;

const NUMERIC = /^-?\d+(\.\d+)?([eE][+-]?\d+)?$/;
const YEAR_MONTH = /^(\d{4})-(\d{2})$/;
const MIDNIGHT = /^(\d{4}-\d{2}-\d{2})(?:[ T]00:00:00(?:\.0+)?)?(?:Z|[+-]00(?::?00)?)?$/;

export function normalizeValue(value: Cell): Norm {
  if (value === null || value === undefined) return null;
  if (typeof value === "number") return value;
  if (typeof value === "boolean") return value ? "true" : "false";
  const s = value.trim().normalize("NFC");
  if (NUMERIC.test(s)) return Number(s);
  const ym = YEAR_MONTH.exec(s);
  if (ym) return `${ym[1]}-${ym[2]}-01`;
  const midnight = MIDNIGHT.exec(s);
  if (midnight) return midnight[1] as string;
  return s.toLowerCase();
}

function valuesEqual(a: Norm, b: Norm, opts: Required<Omit<CompareOptions, "ordered">>): boolean {
  if (a === null || b === null) return a === b;
  if (typeof a === "number" && typeof b === "number") {
    const diff = Math.abs(a - b);
    return diff <= opts.absTolerance || diff <= opts.relTolerance * Math.max(Math.abs(a), Math.abs(b));
  }
  return a === b;
}

function sortKey(v: Norm): [number, number | string] {
  if (v === null) return [0, 0];
  if (typeof v === "number") return [1, v];
  return [2, v];
}

function sortColumn(values: Norm[]): Norm[] {
  return [...values].sort((x, y) => {
    const [tx, vx] = sortKey(x);
    const [ty, vy] = sortKey(y);
    if (tx !== ty) return tx - ty;
    if (typeof vx === "number" && typeof vy === "number") return vx - vy;
    return String(vx) < String(vy) ? -1 : String(vx) > String(vy) ? 1 : 0;
  });
}

function rowsEqual(a: Norm[], b: Norm[], opts: Required<Omit<CompareOptions, "ordered">>): boolean {
  return a.length === b.length && a.every((v, i) => valuesEqual(v, b[i] as Norm, opts));
}

/** Multiset equality of rows with tolerance (greedy matching is fine for small, exact-ish data). */
function sameRowMultiset(expected: Norm[][], actual: Norm[][], opts: Required<Omit<CompareOptions, "ordered">>) {
  const used = new Array<boolean>(actual.length).fill(false);
  for (const row of expected) {
    const idx = actual.findIndex((candidate, i) => !used[i] && rowsEqual(row, candidate, opts));
    if (idx === -1) return false;
    used[idx] = true;
  }
  return true;
}

export function compareResultSets(
  expected: ResultSet,
  actual: ResultSet,
  options: CompareOptions = {},
): CompareOutcome {
  const tol = { relTolerance: options.relTolerance ?? 0.001, absTolerance: options.absTolerance ?? 0.01 };

  if (expected.rows.length !== actual.rows.length) {
    return { match: false, reason: `row count differs: expected ${expected.rows.length}, got ${actual.rows.length}` };
  }
  if (expected.rows.length === 0) return { match: true, reason: "both empty" };
  if (actual.columns.length < expected.columns.length) {
    return {
      match: false,
      reason: `too few columns: expected at least ${expected.columns.length}, got ${actual.columns.length}`,
    };
  }

  const exp = expected.rows.map((r) => r.map(normalizeValue));
  const act = actual.rows.map((r) => r.map(normalizeValue));
  const expCols = expected.columns.map((_, c) => exp.map((r) => r[c] as Norm));
  const actCols = actual.columns.map((_, c) => act.map((r) => r[c] as Norm));

  // Candidate actual columns for each expected column: same multiset of values.
  const candidates = expCols.map((col) => {
    const sorted = sortColumn(col);
    return actCols
      .map((acol, i) => ({ i, sorted: sortColumn(acol) }))
      .filter(({ sorted: s }) => rowsEqual(sorted, s, tol))
      .map(({ i }) => i);
  });
  const missing = candidates.findIndex((c) => c.length === 0);
  if (missing !== -1) {
    return {
      match: false,
      reason: `no column in the agent's result matches expected column "${expected.columns[missing]}"`,
    };
  }

  // Try column assignments until one makes the rows line up.
  const assignment: number[] = [];
  const usedCols = new Set<number>();
  let attempts = 0;
  const search = (k: number): boolean => {
    if (++attempts > 10_000) return false;
    if (k === expCols.length) {
      const projected = act.map((row) => assignment.map((c) => row[c] as Norm));
      return options.ordered
        ? exp.every((row, i) => rowsEqual(row, projected[i] as Norm[], tol))
        : sameRowMultiset(exp, projected, tol);
    }
    for (const c of candidates[k] as number[]) {
      if (usedCols.has(c)) continue;
      usedCols.add(c);
      assignment.push(c);
      if (search(k + 1)) return true;
      assignment.pop();
      usedCols.delete(c);
    }
    return false;
  };

  if (search(0)) return { match: true, reason: "result sets match" };
  return {
    match: false,
    reason: options.ordered ? "same values but rows are in a different order or misaligned" : "rows do not line up",
  };
}
