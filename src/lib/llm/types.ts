/**
 * Provider-neutral LLM interface. The agent loop only talks to this, so adding
 * another vendor means writing one adapter, not touching the agent.
 */

export interface JsonSchema {
  type: "object";
  properties: Record<string, unknown>;
  required?: string[];
  additionalProperties?: boolean;
}

export interface ToolDefinition {
  name: string;
  description: string;
  inputSchema: JsonSchema;
}

export interface ToolCall {
  id: string;
  name: string;
  input: Record<string, unknown>;
}

export interface ToolResult {
  toolCallId: string;
  content: string;
  isError: boolean;
}

export type ChatMessage =
  | { role: "user"; content: string }
  | {
      role: "assistant";
      text: string;
      toolCalls: ToolCall[];
      /**
       * Opaque, provider-specific copy of the assistant turn. Providers that
       * need their raw content echoed back verbatim (e.g. Anthropic thinking
       * blocks during tool use) put it here.
       */
      providerData?: unknown;
    }
  | { role: "tool_results"; results: ToolResult[] };

export type StopReason = "end_turn" | "tool_use" | "max_tokens" | "refusal" | "other";

export interface CompletionRequest {
  system: string;
  messages: ChatMessage[];
  tools: ToolDefinition[];
  /** "none" forces a plain-text answer (used when the step budget runs out). */
  toolChoice?: "auto" | "none";
  signal?: AbortSignal;
}

export interface TokenUsage {
  inputTokens: number;
  outputTokens: number;
}

export interface CompletionResponse {
  text: string;
  toolCalls: ToolCall[];
  stopReason: StopReason;
  usage: TokenUsage;
  providerData?: unknown;
}

export interface LLMProvider {
  readonly name: string;
  readonly model: string;
  complete(request: CompletionRequest): Promise<CompletionResponse>;
}

export class LLMError extends Error {
  constructor(
    message: string,
    readonly status?: number,
    readonly retryable = false,
  ) {
    super(message);
  }
}
