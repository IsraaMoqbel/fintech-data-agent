import {
  LLMError,
  type ChatMessage,
  type CompletionRequest,
  type CompletionResponse,
  type LLMProvider,
  type StopReason,
  type ToolCall,
} from "./types";

/**
 * Anthropic Messages API adapter using plain fetch (no SDK dependency).
 * Docs: https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-tool-calls
 */

export interface AnthropicOptions {
  apiKey: string;
  model: string;
  maxTokens: number;
  baseUrl?: string;
  /** Sent as output_config.effort when set; otherwise the model default applies. */
  effort?: string;
  /** Injectable for tests. */
  fetchImpl?: typeof fetch;
  maxRetries?: number;
  /** Per-request timeout. */
  timeoutMs?: number;
  /** Injectable for tests so retries don't actually wait. */
  sleep?: (ms: number) => Promise<void>;
}

type AnthropicContentBlock =
  | { type: "text"; text: string }
  | { type: "tool_use"; id: string; name: string; input: Record<string, unknown> }
  | { type: "tool_result"; tool_use_id: string; content: string; is_error?: boolean }
  | { type: string; [key: string]: unknown };

interface AnthropicMessage {
  role: "user" | "assistant";
  content: string | AnthropicContentBlock[];
}

interface AnthropicResponse {
  content: AnthropicContentBlock[];
  stop_reason: string | null;
  usage?: { input_tokens?: number; output_tokens?: number };
}

// Current API version. Unknown stop_reason values are tolerated (mapped to "other").
const API_VERSION = "2026-10-21";
const RETRYABLE_STATUS = new Set([408, 429, 500, 502, 503, 504, 529]);

const defaultSleep = (ms: number) => new Promise<void>((resolve) => setTimeout(resolve, ms));

export function toAnthropicMessages(messages: ChatMessage[]): AnthropicMessage[] {
  return messages.map((m): AnthropicMessage => {
    switch (m.role) {
      case "user":
        return { role: "user", content: m.content };
      case "assistant": {
        // Echo the provider's own content unchanged when we have it (keeps
        // thinking blocks and their signatures intact across tool calls).
        if (Array.isArray(m.providerData)) {
          return { role: "assistant", content: m.providerData as AnthropicContentBlock[] };
        }
        const blocks: AnthropicContentBlock[] = [];
        if (m.text) blocks.push({ type: "text", text: m.text });
        for (const call of m.toolCalls) {
          blocks.push({ type: "tool_use", id: call.id, name: call.name, input: call.input });
        }
        return { role: "assistant", content: blocks };
      }
      case "tool_results":
        return {
          role: "user",
          content: m.results.map((r) => ({
            type: "tool_result",
            tool_use_id: r.toolCallId,
            content: r.content,
            ...(r.isError ? { is_error: true } : {}),
          })),
        };
    }
  });
}

function mapStopReason(reason: string | null): StopReason {
  switch (reason) {
    case "end_turn":
    case "stop_sequence":
      return "end_turn";
    case "tool_use":
      return "tool_use";
    case "max_tokens":
      return "max_tokens";
    case "refusal":
      return "refusal";
    default:
      return "other";
  }
}

export class AnthropicProvider implements LLMProvider {
  readonly name = "anthropic";
  readonly model: string;
  private readonly apiKey: string;
  private readonly maxTokens: number;
  private readonly baseUrl: string;
  private readonly effort: string | undefined;
  private readonly fetchImpl: typeof fetch;
  private readonly maxRetries: number;
  private readonly timeoutMs: number;
  private readonly sleep: (ms: number) => Promise<void>;

  constructor(options: AnthropicOptions) {
    if (!options.apiKey) throw new LLMError("ANTHROPIC_API_KEY is not set.");
    this.apiKey = options.apiKey;
    this.model = options.model;
    this.maxTokens = options.maxTokens;
    this.baseUrl = (options.baseUrl ?? "https://api.anthropic.com").replace(/\/+$/, "");
    this.effort = options.effort;
    this.fetchImpl = options.fetchImpl ?? ((...args) => fetch(...args));
    this.maxRetries = options.maxRetries ?? 2;
    this.timeoutMs = options.timeoutMs ?? 90_000;
    this.sleep = options.sleep ?? defaultSleep;
  }

  buildRequestBody(request: CompletionRequest): Record<string, unknown> {
    const body: Record<string, unknown> = {
      model: this.model,
      max_tokens: this.maxTokens,
      // The system prompt is identical on every step of a run, so mark it cacheable.
      system: [{ type: "text", text: request.system, cache_control: { type: "ephemeral" } }],
      messages: toAnthropicMessages(request.messages),
    };
    if (this.effort) body.output_config = { effort: this.effort };
    if (request.tools.length > 0) {
      body.tools = request.tools.map((t) => ({
        name: t.name,
        description: t.description,
        input_schema: t.inputSchema,
      }));
      if (request.toolChoice === "none") body.tool_choice = { type: "none" };
    }
    return body;
  }

  async complete(request: CompletionRequest): Promise<CompletionResponse> {
    const body = JSON.stringify(this.buildRequestBody(request));
    let attempt = 0;

    for (;;) {
      const signals = [AbortSignal.timeout(this.timeoutMs)];
      if (request.signal) signals.push(request.signal);

      let response: Response;
      try {
        response = await this.fetchImpl(`${this.baseUrl}/v1/messages`, {
          method: "POST",
          headers: {
            "content-type": "application/json",
            "x-api-key": this.apiKey,
            "anthropic-version": API_VERSION,
          },
          body,
          signal: AbortSignal.any(signals),
        });
      } catch (err) {
        if (request.signal?.aborted) throw new LLMError("Request aborted.");
        if (attempt < this.maxRetries) {
          await this.sleep(this.backoffMs(attempt, null));
          attempt++;
          continue;
        }
        throw new LLMError(`Could not reach the Anthropic API: ${(err as Error).message}`, undefined, true);
      }

      if (response.ok) {
        const data = (await response.json()) as AnthropicResponse;
        return this.parseResponse(data);
      }

      const retryable = RETRYABLE_STATUS.has(response.status);
      if (retryable && attempt < this.maxRetries) {
        await this.sleep(this.backoffMs(attempt, response.headers.get("retry-after")));
        attempt++;
        continue;
      }
      throw new LLMError(await this.describeError(response), response.status, retryable);
    }
  }

  parseResponse(data: AnthropicResponse): CompletionResponse {
    const content = Array.isArray(data.content) ? data.content : [];
    const text = content
      .filter((b): b is { type: "text"; text: string } => b.type === "text" && typeof b.text === "string")
      .map((b) => b.text)
      .join("\n")
      .trim();
    const toolCalls: ToolCall[] = content
      .filter((b) => b.type === "tool_use")
      .map((b) => {
        const block = b as { id: string; name: string; input: unknown };
        const input =
          block.input && typeof block.input === "object" ? (block.input as Record<string, unknown>) : {};
        return { id: block.id, name: block.name, input };
      });
    return {
      text,
      toolCalls,
      stopReason: mapStopReason(data.stop_reason),
      usage: {
        inputTokens: data.usage?.input_tokens ?? 0,
        outputTokens: data.usage?.output_tokens ?? 0,
      },
      providerData: content,
    };
  }

  private backoffMs(attempt: number, retryAfter: string | null): number {
    const seconds = retryAfter ? Number(retryAfter) : NaN;
    if (Number.isFinite(seconds) && seconds >= 0) return Math.min(seconds * 1000, 30_000);
    return 1000 * 2 ** attempt;
  }

  private async describeError(response: Response): Promise<string> {
    let detail = "";
    try {
      const json = (await response.json()) as { error?: { type?: string; message?: string } };
      detail = json.error?.message ?? "";
    } catch {
      // body was not JSON
    }
    const hint =
      response.status === 401
        ? " Check ANTHROPIC_API_KEY."
        : response.status === 404
          ? " Check ANTHROPIC_MODEL."
          : "";
    return `Anthropic API error ${response.status}${detail ? `: ${detail}` : ""}.${hint}`;
  }
}
