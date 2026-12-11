import type { ChartSpec } from "../chart";
import type { QueryResult } from "../sql/executor";

/**
 * Events streamed from the agent to the UI as NDJSON (one JSON object per
 * line). Shared by the API route and the client so both sides agree on shape.
 */
export type AgentEvent =
  | { type: "step"; id: string; label: string; state: "running" | "ok" | "error"; detail?: string }
  | { type: "query"; sql: string; result: QueryResult }
  | { type: "chart"; spec: ChartSpec }
  | { type: "answer"; text: string }
  | { type: "error"; message: string }
  | { type: "done"; meta: RunMeta };

export interface RunMeta {
  model: string;
  steps: number;
  durationMs: number;
  inputTokens: number;
  outputTokens: number;
  stopReason: AgentStopReason;
}

export type AgentStopReason = "answered" | "max_steps" | "refused" | "error" | "aborted";
