import type { AgentEvent, RunMeta } from "./agent/events";
import type { ChartSpec } from "./chart";
import type { QueryResult } from "./sql/executor";

/** Client-side view of one question and everything streamed back for it. */
export interface StepView {
  id: string;
  label: string;
  state: "running" | "ok" | "error";
  detail?: string;
}

export interface Turn {
  id: string;
  question: string;
  status: "running" | "done" | "error";
  steps: StepView[];
  answer?: string;
  query?: { sql: string; result: QueryResult };
  chart?: ChartSpec;
  error?: string;
  meta?: RunMeta;
}

export function newTurn(id: string, question: string): Turn {
  return { id, question, status: "running", steps: [] };
}

/** Pure reducer: fold one streamed event into the turn. */
export function applyEvent(turn: Turn, event: AgentEvent): Turn {
  switch (event.type) {
    case "step": {
      const existing = turn.steps.find((s) => s.id === event.id);
      if (!existing) {
        return {
          ...turn,
          steps: [...turn.steps, { id: event.id, label: event.label, state: event.state, detail: event.detail }],
        };
      }
      return {
        ...turn,
        steps: turn.steps.map((s) =>
          s.id === event.id
            ? { ...s, label: event.label || s.label, state: event.state, detail: event.detail ?? s.detail }
            : s,
        ),
      };
    }
    case "query":
      // A chart always describes the latest result, so drop any older one.
      return { ...turn, query: { sql: event.sql, result: event.result }, chart: undefined };
    case "chart":
      return { ...turn, chart: event.spec };
    case "answer":
      return { ...turn, answer: event.text };
    case "error":
      return { ...turn, error: event.message, status: "error" };
    case "done": {
      const failed = turn.status === "error" || event.meta.stopReason === "error";
      const interrupted = event.meta.stopReason === "aborted";
      return {
        ...turn,
        meta: event.meta,
        status: failed ? "error" : "done",
        error: interrupted && !turn.error ? "Stopped." : turn.error,
        steps: turn.steps.map((s) =>
          s.state === "running" ? { ...s, state: failed || interrupted ? "error" : "ok" } : s,
        ),
      };
    }
  }
}

/** Mark a turn as failed for errors outside the event stream (network, HTTP 4xx/5xx). */
export function failTurn(turn: Turn, message: string): Turn {
  return {
    ...turn,
    status: "error",
    error: message,
    steps: turn.steps.map((s) => (s.state === "running" ? { ...s, state: "error" } : s)),
  };
}
