import type { ChartSpec } from "../chart";
import type { Database } from "../db/types";
import type { ChatMessage, LLMProvider, ToolResult } from "../llm/types";
import type { AgentEvent, AgentStopReason, RunMeta } from "./events";
import { buildSystemPrompt } from "./system-prompt";
import { executeTool, TOOL_DEFINITIONS, type QueryRecord, type SchemaCache, type ToolContext } from "./tools";

export interface RunAgentOptions {
  question: string;
  provider: LLMProvider;
  db: Database;
  maxSteps: number;
  maxRows: number;
  statementTimeoutMs: number;
  schemaCache?: SchemaCache;
  onEvent?: (event: AgentEvent) => void;
  signal?: AbortSignal;
}

export interface AgentRunResult {
  answer: string;
  query: QueryRecord | null;
  chart: ChartSpec | null;
  /** Every tool call made, in order (useful for evals and debugging). */
  toolCalls: { name: string; input: Record<string, unknown>; isError: boolean }[];
  meta: RunMeta;
}

const STEP_LABELS: Record<string, string> = {
  list_tables: "Exploring schema",
  describe_table: "Reading table",
  run_sql: "Running query",
  render_chart: "Preparing chart",
};

function stepLabel(name: string, input: Record<string, unknown>): string {
  const base = STEP_LABELS[name] ?? `Calling ${name}`;
  if (name === "describe_table" && typeof input.table_name === "string") return `${base} "${input.table_name}"`;
  return base;
}

function shortDetail(content: string, max = 300): string {
  return content.length > max ? `${content.slice(0, max)}…` : content;
}

/**
 * The agent loop: ask the model, run the tools it calls, feed results back,
 * repeat until it answers or the step budget runs out. When the budget is
 * exhausted the model gets one final call with tools disabled so the user
 * still gets an answer based on what was found so far.
 */
export async function runAgent(options: RunAgentOptions): Promise<AgentRunResult> {
  const { provider, maxSteps, signal } = options;
  const emit = options.onEvent ?? (() => {});
  const started = Date.now();
  const system = buildSystemPrompt({ maxRows: options.maxRows });
  const messages: ChatMessage[] = [{ role: "user", content: options.question }];
  const toolCalls: AgentRunResult["toolCalls"] = [];
  const ctx: ToolContext = {
    db: options.db,
    maxRows: options.maxRows,
    timeoutMs: options.statementTimeoutMs,
    schemaCache: options.schemaCache,
    lastQuery: null,
    chart: null,
  };

  let inputTokens = 0;
  let outputTokens = 0;
  let steps = 0;
  let answer = "";
  let stopReason: AgentStopReason = "max_steps";

  const finish = (reason: AgentStopReason): AgentRunResult => {
    const meta: RunMeta = {
      model: provider.model,
      steps,
      durationMs: Date.now() - started,
      inputTokens,
      outputTokens,
      stopReason: reason,
    };
    if (answer) emit({ type: "answer", text: answer });
    emit({ type: "done", meta });
    return { answer, query: ctx.lastQuery, chart: ctx.chart, toolCalls, meta };
  };

  try {
    // maxSteps model calls with tools, plus at most one forced final answer.
    for (let step = 1; step <= maxSteps + 1; step++) {
      if (signal?.aborted) return finish("aborted");
      const finalStep = step > maxSteps;
      steps = step;

      const thinkingId = `llm-${step}`;
      emit({
        type: "step",
        id: thinkingId,
        label: finalStep ? "Step limit reached, writing answer" : step === 1 ? "Planning" : "Thinking",
        state: "running",
      });

      const response = await provider.complete({
        system,
        messages,
        tools: TOOL_DEFINITIONS,
        toolChoice: finalStep ? "none" : "auto",
        signal,
      });
      inputTokens += response.usage.inputTokens;
      outputTokens += response.usage.outputTokens;
      emit({ type: "step", id: thinkingId, label: "", state: "ok" });

      messages.push({
        role: "assistant",
        text: response.text,
        toolCalls: response.toolCalls,
        providerData: response.providerData,
      });

      if (response.toolCalls.length === 0) {
        if (response.stopReason === "refusal") {
          answer = response.text || "The model declined to answer this question.";
          return finish("refused");
        }
        answer = response.text || "I could not produce an answer.";
        if (response.stopReason === "max_tokens") answer += " (answer truncated: token limit reached)";
        stopReason = finalStep ? "max_steps" : "answered";
        return finish(stopReason);
      }

      if (finalStep) {
        // Tools were disabled; a tool call here means the model ignored that.
        answer = response.text || `I couldn't finish within ${maxSteps} steps. Try a more specific question.`;
        return finish("max_steps");
      }

      const results: ToolResult[] = [];
      for (const call of response.toolCalls) {
        const id = `tool-${call.id}`;
        emit({ type: "step", id, label: stepLabel(call.name, call.input), state: "running" });
        const outcome = await executeTool(call.name, call.input, ctx);
        toolCalls.push({ name: call.name, input: call.input, isError: outcome.isError });
        results.push({ toolCallId: call.id, content: outcome.content, isError: outcome.isError });

        emit({
          type: "step",
          id,
          label: "",
          state: outcome.isError ? "error" : "ok",
          detail: outcome.isError
            ? shortDetail(outcome.content)
            : outcome.query
              ? `${outcome.query.result.rowCount} row${outcome.query.result.rowCount === 1 ? "" : "s"} in ${outcome.query.result.durationMs} ms`
              : undefined,
        });
        if (outcome.query) emit({ type: "query", sql: outcome.query.sql, result: outcome.query.result });
        if (outcome.chart) emit({ type: "chart", spec: outcome.chart });
      }
      messages.push({ role: "tool_results", results });
    }
    return finish(stopReason);
  } catch (e) {
    if (signal?.aborted) return finish("aborted");
    const message = e instanceof Error ? e.message : String(e);
    emit({ type: "error", message });
    answer = "";
    return finish("error");
  }
}
