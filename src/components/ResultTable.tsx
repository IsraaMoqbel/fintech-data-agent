"use client";

import { formatCell, toCsv } from "@/lib/format";
import type { QueryResult } from "@/lib/sql/executor";

export function ResultTable({ result }: { result: QueryResult }) {
  const download = () => {
    const blob = new Blob([toCsv(result)], { type: "text/csv;charset=utf-8" });
    const url = URL.createObjectURL(blob);
    const link = document.createElement("a");
    link.href = url;
    link.download = "query-result.csv";
    link.click();
    setTimeout(() => URL.revokeObjectURL(url), 1000);
  };

  return (
    <section className="table-block" aria-label="Query result">
      <div className="table-toolbar">
        <span>
          {result.rowCount} row{result.rowCount === 1 ? "" : "s"}
          {result.truncated ? ` (truncated to the first ${result.rowCount})` : ""} · {result.durationMs} ms
        </span>
        {result.rowCount > 0 && (
          <button type="button" className="link-button" onClick={download}>
            Download CSV
          </button>
        )}
      </div>
      {result.rowCount === 0 ? (
        <p className="muted">The query returned no rows.</p>
      ) : (
        <div className="table-scroll">
          <table>
            <thead>
              <tr>
                {result.columns.map((c, i) => (
                  <th key={i} className={c.type === "number" ? "num" : undefined} scope="col">
                    {c.name}
                  </th>
                ))}
              </tr>
            </thead>
            <tbody>
              {result.rows.map((row, r) => (
                <tr key={r}>
                  {row.map((cell, c) => {
                    const type = result.columns[c]?.type ?? "other";
                    return (
                      <td key={c} className={type === "number" ? "num" : undefined}>
                        {formatCell(cell, type)}
                      </td>
                    );
                  })}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </section>
  );
}
