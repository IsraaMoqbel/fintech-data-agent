"use client";

import { useMemo } from "react";
import {
  Bar,
  BarChart,
  CartesianGrid,
  Legend,
  Line,
  LineChart,
  ResponsiveContainer,
  Tooltip,
  XAxis,
  YAxis,
} from "recharts";
import { buildChartData, type ChartSpec } from "@/lib/chart";
import { formatAxisLabel, formatCompact } from "@/lib/format";
import type { QueryResult } from "@/lib/sql/executor";

// Categorical slots in fixed order (validated palette; light/dark values live in globals.css).
const SERIES_COLORS = ["var(--series-1)", "var(--series-2)", "var(--series-3)", "var(--series-4)"];

const axisTick = { fill: "var(--text-secondary)", fontSize: 12 };
const tooltipStyle = {
  background: "var(--surface)",
  border: "1px solid var(--border)",
  borderRadius: 8,
  color: "var(--text-primary)",
  fontSize: 13,
};
const formatTooltipValue = (value: unknown) =>
  typeof value === "number" ? value.toLocaleString("en-US", { maximumFractionDigits: 2 }) : String(value);
const formatLegend = (value: unknown) => <span className="legend-label">{String(value)}</span>;
const formatYTick = (value: unknown) => formatCompact(Number(value));

export function ResultChart({ result, spec }: { result: QueryResult; spec: ChartSpec }) {
  const data = useMemo(() => buildChartData(result, spec), [result, spec]);
  const showLegend = data.series.length > 1;
  const margin = { top: 8, right: 16, bottom: 0, left: 0 };

  return (
    <figure className="chart">
      {spec.title && <figcaption>{spec.title}</figcaption>}
      <div className="chart-canvas">
        <ResponsiveContainer width="100%" height={280}>
          {spec.type === "line" ? (
            <LineChart data={data.rows} margin={margin}>
              <CartesianGrid vertical={false} stroke="var(--grid)" />
              <XAxis
                dataKey={data.xKey}
                tickFormatter={formatAxisLabel}
                tick={axisTick}
                tickLine={false}
                axisLine={{ stroke: "var(--axis)" }}
                minTickGap={16}
              />
              <YAxis tickFormatter={formatYTick} tick={axisTick} tickLine={false} axisLine={false} width={56} />
              <Tooltip
                formatter={formatTooltipValue}
                labelFormatter={formatAxisLabel}
                contentStyle={tooltipStyle}
                cursor={{ stroke: "var(--axis)" }}
              />
              {showLegend && <Legend formatter={formatLegend} iconType="plainline" />}
              {data.series.map((s, i) => (
                <Line
                  key={s}
                  type="linear"
                  dataKey={s}
                  name={s}
                  stroke={SERIES_COLORS[i % SERIES_COLORS.length]}
                  strokeWidth={2}
                  dot={data.rows.length <= 24 ? { r: 4, strokeWidth: 2, stroke: "var(--surface)" } : false}
                  activeDot={{ r: 5, strokeWidth: 2, stroke: "var(--surface)" }}
                  connectNulls
                  isAnimationActive={false}
                />
              ))}
            </LineChart>
          ) : (
            <BarChart data={data.rows} margin={margin} barGap={2}>
              <CartesianGrid vertical={false} stroke="var(--grid)" />
              <XAxis
                dataKey={data.xKey}
                tickFormatter={formatAxisLabel}
                tick={axisTick}
                tickLine={false}
                axisLine={{ stroke: "var(--axis)" }}
                interval="preserveStartEnd"
                minTickGap={8}
              />
              <YAxis tickFormatter={formatYTick} tick={axisTick} tickLine={false} axisLine={false} width={56} />
              <Tooltip
                formatter={formatTooltipValue}
                labelFormatter={formatAxisLabel}
                contentStyle={tooltipStyle}
                cursor={{ fill: "var(--hover)" }}
              />
              {showLegend && <Legend formatter={formatLegend} iconType="square" />}
              {data.series.map((s, i) => (
                <Bar
                  key={s}
                  dataKey={s}
                  name={s}
                  fill={SERIES_COLORS[i % SERIES_COLORS.length]}
                  radius={[4, 4, 0, 0]}
                  maxBarSize={48}
                  isAnimationActive={false}
                />
              ))}
            </BarChart>
          )}
        </ResponsiveContainer>
      </div>
    </figure>
  );
}
