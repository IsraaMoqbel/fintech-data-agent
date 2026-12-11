import { describe, expect, it, vi } from "vitest";
import { AnthropicProvider, toAnthropicMessages } from "../src/lib/llm/anthropic";
import { LLMError, type CompletionRequest } from "../src/lib/llm/types";

const jsonResponse = (status: number, body: unknown, headers: Record<string, string> = {}) =>
  new Response(JSON.stringify(body), { status, headers: { "content-type": "application/json", ...headers } });

const request: CompletionRequest = {
  system: "You are a test.",
  messages: [{ role: "user", content: "How many customers?" }],
  tools: [
    {
      name: "run_sql",
      description: "Run SQL",
      inputSchema: { type: "object", properties: { query: { type: "string" } }, required: ["query"] },
    },
  ],
};

function makeProvider(fetchImpl: typeof fetch, extra: Partial<ConstructorParameters<typeof AnthropicProvider>[0]> = {}) {
  return new AnthropicProvider({
    apiKey: "test-key",
    model: "claude-test",
    maxTokens: 1000,
    fetchImpl,
    sleep: async () => {},
    ...extra,
  });
}

describe("AnthropicProvider", () => {
  it("refuses to start without an API key", () => {
    expect(() => makeProvider(vi.fn() as unknown as typeof fetch, { apiKey: "" })).toThrow(LLMError);
  });

  it("sends a Messages API request with tools, headers and a cacheable system prompt", async () => {
    const fetchMock = vi.fn(async () =>
      jsonResponse(200, { content: [{ type: "text", text: "42" }], stop_reason: "end_turn", usage: {} }),
    );
    await makeProvider(fetchMock as unknown as typeof fetch).complete(request);

    expect(fetchMock).toHaveBeenCalledTimes(1);
    const [url, init] = fetchMock.mock.calls[0] as unknown as [string, RequestInit];
    expect(url).toBe("https://api.anthropic.com/v1/messages");
    const headers = init.headers as Record<string, string>;
    expect(headers["x-api-key"]).toBe("test-key");
    expect(headers["anthropic-version"]).toMatch(/^\d{4}-\d{2}-\d{2}$/);
    const body = JSON.parse(init.body as string);
    expect(body.model).toBe("claude-test");
    expect(body.max_tokens).toBe(1000);
    expect(body.system).toEqual([{ type: "text", text: "You are a test.", cache_control: { type: "ephemeral" } }]);
    expect(body.tools[0]).toEqual({
      name: "run_sql",
      description: "Run SQL",
      input_schema: { type: "object", properties: { query: { type: "string" } }, required: ["query"] },
    });
    expect(body.tool_choice).toBeUndefined();
  });

  it("sets tool_choice none when tools are disabled for the final step", () => {
    const body = makeProvider(vi.fn() as unknown as typeof fetch).buildRequestBody({ ...request, toolChoice: "none" });
    expect(body.tool_choice).toEqual({ type: "none" });
  });

  it("parses text, tool calls, stop reason and usage, keeping raw content for the next turn", async () => {
    const content = [
      { type: "thinking", thinking: "...", signature: "sig" },
      { type: "text", text: "Let me check." },
      { type: "tool_use", id: "toolu_1", name: "run_sql", input: { query: "SELECT 1" } },
    ];
    const fetchMock = vi.fn(async () =>
      jsonResponse(200, { content, stop_reason: "tool_use", usage: { input_tokens: 12, output_tokens: 7 } }),
    );
    const res = await makeProvider(fetchMock as unknown as typeof fetch).complete(request);
    expect(res.text).toBe("Let me check.");
    expect(res.toolCalls).toEqual([{ id: "toolu_1", name: "run_sql", input: { query: "SELECT 1" } }]);
    expect(res.stopReason).toBe("tool_use");
    expect(res.usage).toEqual({ inputTokens: 12, outputTokens: 7 });
    expect(res.providerData).toEqual(content);
  });

  it("maps unknown stop reasons to 'other'", () => {
    const p = makeProvider(vi.fn() as unknown as typeof fetch);
    expect(p.parseResponse({ content: [], stop_reason: "something_new" }).stopReason).toBe("other");
  });

  it("retries overloaded/rate-limited responses, then succeeds", async () => {
    const fetchMock = vi
      .fn()
      .mockResolvedValueOnce(jsonResponse(529, { error: { type: "overloaded_error", message: "Overloaded" } }))
      .mockResolvedValueOnce(jsonResponse(429, { error: { message: "rate" } }, { "retry-after": "1" }))
      .mockResolvedValueOnce(jsonResponse(200, { content: [{ type: "text", text: "ok" }], stop_reason: "end_turn" }));
    const sleep = vi.fn(async () => {});
    const res = await makeProvider(fetchMock as unknown as typeof fetch, { sleep }).complete(request);
    expect(res.text).toBe("ok");
    expect(fetchMock).toHaveBeenCalledTimes(3);
    expect(sleep).toHaveBeenCalledWith(1000);
  });

  it("does not retry client errors and explains auth failures", async () => {
    const fetchMock = vi.fn(async () =>
      jsonResponse(401, { error: { type: "authentication_error", message: "invalid x-api-key" } }),
    );
    await expect(makeProvider(fetchMock as unknown as typeof fetch).complete(request)).rejects.toThrow(
      /401: invalid x-api-key\. Check ANTHROPIC_API_KEY/,
    );
    expect(fetchMock).toHaveBeenCalledTimes(1);
  });
});

describe("toAnthropicMessages", () => {
  it("echoes provider content verbatim and puts tool results in a user turn", () => {
    const raw = [{ type: "tool_use", id: "toolu_1", name: "list_tables", input: {} }];
    const out = toAnthropicMessages([
      { role: "user", content: "hi" },
      { role: "assistant", text: "", toolCalls: [{ id: "toolu_1", name: "list_tables", input: {} }], providerData: raw },
      { role: "tool_results", results: [{ toolCallId: "toolu_1", content: "boom", isError: true }] },
    ]);
    expect(out).toEqual([
      { role: "user", content: "hi" },
      { role: "assistant", content: raw },
      { role: "user", content: [{ type: "tool_result", tool_use_id: "toolu_1", content: "boom", is_error: true }] },
    ]);
  });

  it("rebuilds assistant content when no raw copy is available", () => {
    const out = toAnthropicMessages([
      { role: "assistant", text: "Checking", toolCalls: [{ id: "a", name: "run_sql", input: { query: "SELECT 1" } }] },
    ]);
    expect(out[0]).toEqual({
      role: "assistant",
      content: [
        { type: "text", text: "Checking" },
        { type: "tool_use", id: "a", name: "run_sql", input: { query: "SELECT 1" } },
      ],
    });
  });
});
