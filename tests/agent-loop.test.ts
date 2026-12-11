import { describe, expect, it } from "vitest";
import type { AgentEvent } from "../src/lib/agent/events";
import { runAgent } from "../src/lib/agent/run-agent";
import type { CompletionRequest, CompletionResponse, LLMProvider } from "../src/lib/llm/types";
import { FakeDatabase, OID, field } from "./helpers/fake-db";

/** A provider that replays canned responses and records every request it gets. */
class ScriptedProvider implements LLMProvider {
  readonly name = "scripted";
  readonly model = "scripted-model";
  readonly requests: CompletionRequest[] = [];
  constructor(private readonly script: CompletionResponse[]) {}

  async complete(request: CompletionRequest): Promise<CompletionResponse> {
    // Snapshot: the agent mutates the messages array after the call.
    this.requests.push({ ...request, messages: [...request.messages] });
    const next = this.script.shift();
    if (!next) throw new Error("ScriptedProvider: script exhausted");
    return next;
  }
}

const usage = { inputTokens: 100, outputTokens: 20 };
const toolTurn = (calls: { id: string; name: string; input: Record<string, unknown> }[]): CompletionResponse => ({
  text: "",
  toolCalls: calls,
  stopReason: "tool_use",
  usage,
});
const answerTurn = (text: string): CompletionResponse => ({ text, toolCalls: [], stopReason: "end_turn", usage });

function makeDb() {
  return new FakeDatabase().on(/agent_query/, () => ({
    fields: [field("category", OID.TEXT), field("spend_usd", OID.NUMERIC)],
    rows: [
      ["Airlines", "120000.50"],
      ["Electronics", "98000.00"],
    ],
  }));
}

const baseOptions = { maxRows: 200, statementTimeoutMs: 1000 };

describe("runAgent", () => {
  it("runs tools, feeds results back and returns the final answer with the last query and chart", async () => {
    const provider = new ScriptedProvider([
      toolTurn([
        {
          id: "t1",
          name: "run_sql",
          input: { query: "SELECT name AS category, 1 AS spend_usd FROM merchant_categories" },
        },
      ]),
      toolTurn([{ id: "t2", name: "render_chart", input: { type: "bar", x: "category", y: ["spend_usd"] } }]),
      answerTurn("Airlines led spend with $120,000.50."),
    ]);
    const events: AgentEvent[] = [];
    const result = await runAgent({
      ...baseOptions,
      question: "Top categories?",
      provider,
      db: makeDb(),
      maxSteps: 5,
      onEvent: (e) => events.push(e),
    });

    expect(result.answer).toBe("Airlines led spend with $120,000.50.");
    expect(result.meta.stopReason).toBe("answered");
    expect(result.meta.steps).toBe(3);
    expect(result.meta.inputTokens).toBe(300);
    expect(result.query?.result.rows[0]).toEqual(["Airlines", "120000.50"]);
    expect(result.chart).toMatchObject({ type: "bar", x: "category", y: ["spend_usd"] });
    expect(result.toolCalls.map((c) => c.name)).toEqual(["run_sql", "render_chart"]);

    // Second request must carry the assistant tool call followed by its result.
    const second = provider.requests[1]!;
    expect(second.messages.map((m) => m.role)).toEqual(["user", "assistant", "tool_results"]);
    const toolResults = second.messages[2];
    expect(toolResults?.role === "tool_results" && toolResults.results[0]?.toolCallId).toBe("t1");
    expect(toolResults?.role === "tool_results" && toolResults.results[0]?.isError).toBe(false);

    const types = events.map((e) => e.type);
    expect(types).toContain("query");
    expect(types).toContain("chart");
    expect(types.slice(-2)).toEqual(["answer", "done"]);
  });

  it("returns tool errors to the model so it can self-correct", async () => {
    const provider = new ScriptedProvider([
      toolTurn([{ id: "bad", name: "run_sql", input: { query: "DELETE FROM transactions" } }]),
      toolTurn([{ id: "good", name: "run_sql", input: { query: "SELECT 1 AS spend_usd" } }]),
      answerTurn("Done."),
    ]);
    const result = await runAgent({ ...baseOptions, question: "q", provider, db: makeDb(), maxSteps: 5 });
    const retry = provider.requests[1]!.messages[2];
    expect(retry?.role).toBe("tool_results");
    if (retry?.role === "tool_results") {
      expect(retry.results[0]?.isError).toBe(true);
      expect(retry.results[0]?.content).toMatch(/safety validator/);
    }
    expect(result.toolCalls.map((c) => c.isError)).toEqual([true, false]);
    expect(result.answer).toBe("Done.");
  });

  it("caps the number of steps and forces a final answer without tools", async () => {
    const loop = () => toolTurn([{ id: `t${Math.random()}`, name: "list_tables", input: {} }]);
    const provider = new ScriptedProvider([loop(), loop(), answerTurn("Partial answer based on what I found.")]);
    const db = new FakeDatabase().on(/pg_class/, () => ({ fields: [], rows: [] }));
    const result = await runAgent({ ...baseOptions, question: "q", provider, db, maxSteps: 2 });

    expect(provider.requests).toHaveLength(3);
    expect(provider.requests[0]?.toolChoice).toBe("auto");
    expect(provider.requests[2]?.toolChoice).toBe("none");
    expect(result.meta.stopReason).toBe("max_steps");
    expect(result.answer).toBe("Partial answer based on what I found.");
  });

  it("reports provider failures as an error event instead of throwing", async () => {
    const provider: LLMProvider = {
      name: "broken",
      model: "broken",
      complete: async () => {
        throw new Error("Anthropic API error 401. Check ANTHROPIC_API_KEY.");
      },
    };
    const events: AgentEvent[] = [];
    const result = await runAgent({
      ...baseOptions,
      question: "q",
      provider,
      db: makeDb(),
      maxSteps: 3,
      onEvent: (e) => events.push(e),
    });
    expect(result.meta.stopReason).toBe("error");
    expect(events.find((e) => e.type === "error")).toEqual({
      type: "error",
      message: "Anthropic API error 401. Check ANTHROPIC_API_KEY.",
    });
  });

  it("stops immediately when the request is aborted", async () => {
    const controller = new AbortController();
    controller.abort();
    const provider = new ScriptedProvider([answerTurn("never")]);
    const result = await runAgent({
      ...baseOptions,
      question: "q",
      provider,
      db: makeDb(),
      maxSteps: 3,
      signal: controller.signal,
    });
    expect(result.meta.stopReason).toBe("aborted");
    expect(provider.requests).toHaveLength(0);
  });

  it("passes the dataset context and tools to the model", async () => {
    const provider = new ScriptedProvider([answerTurn("ok")]);
    await runAgent({ ...baseOptions, question: "q", provider, db: makeDb(), maxSteps: 1 });
    const req = provider.requests[0]!;
    expect(req.system).toContain("Treat 2026-07-01 as today");
    expect(req.tools.map((t) => t.name)).toEqual(["list_tables", "describe_table", "run_sql", "render_chart"]);
  });
});
