import type { AppConfig } from "../config";
import { AnthropicProvider } from "./anthropic";
import { LLMError, type LLMProvider } from "./types";

export * from "./types";

/** Build the configured provider. Throws a readable LLMError if it isn't usable. */
export function createProvider(config: AppConfig): LLMProvider {
  switch (config.llm.provider) {
    case "anthropic":
      if (!config.llm.anthropicApiKey) {
        throw new LLMError(
          "ANTHROPIC_API_KEY is not set. Add it to .env (see .env.example) and restart the app.",
        );
      }
      return new AnthropicProvider({
        apiKey: config.llm.anthropicApiKey,
        model: config.llm.anthropicModel,
        maxTokens: config.llm.maxTokens,
        baseUrl: config.llm.anthropicBaseUrl,
        effort: config.llm.anthropicEffort,
      });
    default:
      throw new LLMError(`Unsupported LLM_PROVIDER "${config.llm.provider}". Supported: anthropic.`);
  }
}
