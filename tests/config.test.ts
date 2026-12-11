import { describe, expect, it, vi } from "vitest";
import { DEFAULT_ANTHROPIC_MODEL, loadConfig } from "../src/lib/config";
import { createProvider } from "../src/lib/llm";
import { AnthropicProvider } from "../src/lib/llm/anthropic";

describe("loadConfig", () => {
  it("applies safe defaults", () => {
    const config = loadConfig({});
    expect(config.databaseUrl).toBeUndefined();
    expect(config.sql).toEqual({ statementTimeoutMs: 5000, maxRows: 200 });
    expect(config.agent.maxSteps).toBe(10);
    expect(config.llm.anthropicModel).toBe(DEFAULT_ANTHROPIC_MODEL);
    expect(config.llm.anthropicApiKey).toBeUndefined();
    expect(config.llm.anthropicEffort).toBeUndefined();
  });

  it("parses and bounds numeric settings", () => {
    expect(loadConfig({ SQL_MAX_ROWS: "50", AGENT_MAX_STEPS: "4" }).sql.maxRows).toBe(50);
    expect(() => loadConfig({ SQL_MAX_ROWS: "0" })).toThrow(/SQL_MAX_ROWS/);
    expect(() => loadConfig({ AGENT_MAX_STEPS: "abc" })).toThrow(/AGENT_MAX_STEPS/);
    expect(() => loadConfig({ SQL_STATEMENT_TIMEOUT_MS: "999999" })).toThrow(/SQL_STATEMENT_TIMEOUT_MS/);
  });

  it("treats blank values as unset and validates effort", () => {
    expect(loadConfig({ ANTHROPIC_API_KEY: "   ", ANTHROPIC_EFFORT: "" }).llm.anthropicApiKey).toBeUndefined();
    expect(loadConfig({ ANTHROPIC_EFFORT: "Medium" }).llm.anthropicEffort).toBe("medium");
    expect(() => loadConfig({ ANTHROPIC_EFFORT: "turbo" })).toThrow(/ANTHROPIC_EFFORT/);
  });
});

describe("createProvider", () => {
  it("explains a missing API key", () => {
    expect(() => createProvider(loadConfig({}))).toThrow(/ANTHROPIC_API_KEY is not set/);
  });

  it("rejects unknown providers", () => {
    expect(() => createProvider(loadConfig({ LLM_PROVIDER: "other", ANTHROPIC_API_KEY: "k" }))).toThrow(
      /Unsupported LLM_PROVIDER/,
    );
  });

  it("builds the Anthropic provider with the configured model", () => {
    const provider = createProvider(loadConfig({ ANTHROPIC_API_KEY: "k", ANTHROPIC_MODEL: "claude-x" }));
    expect(provider).toBeInstanceOf(AnthropicProvider);
    expect(provider.model).toBe("claude-x");
  });

  it("sends effort only when configured", () => {
    const base = { apiKey: "k", model: "m", maxTokens: 100, fetchImpl: vi.fn() as unknown as typeof fetch };
    const req = { system: "s", messages: [], tools: [] };
    expect(new AnthropicProvider(base).buildRequestBody(req).output_config).toBeUndefined();
    expect(new AnthropicProvider({ ...base, effort: "low" }).buildRequestBody(req).output_config).toEqual({
      effort: "low",
    });
  });
});
