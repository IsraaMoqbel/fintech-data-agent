/**
 * Typed, validated configuration from environment variables. Secrets are only
 * ever read from the environment; nothing here has a hard-coded key.
 */

export const DEFAULT_ANTHROPIC_MODEL = "claude-sonnet-5-5";

export interface AppConfig {
  databaseUrl: string | undefined;
  sql: {
    statementTimeoutMs: number;
    maxRows: number;
  };
  agent: {
    maxSteps: number;
  };
  llm: {
    provider: string;
    anthropicApiKey: string | undefined;
    anthropicModel: string;
    anthropicBaseUrl: string;
    /** Optional effort level (output_config.effort); unset = the model's default. */
    anthropicEffort: AnthropicEffort | undefined;
    maxTokens: number;
  };
}

const nonEmpty = (v: string | undefined) => (v && v.trim() !== "" ? v.trim() : undefined);

export const ANTHROPIC_EFFORTS = ["low", "medium", "high", "xhigh", "max"] as const;
export type AnthropicEffort = (typeof ANTHROPIC_EFFORTS)[number];

type Env = Record<string, string | undefined>;

function effortFromEnv(env: Env): AnthropicEffort | undefined {
  const raw = nonEmpty(env.ANTHROPIC_EFFORT)?.toLowerCase();
  if (raw === undefined) return undefined;
  if (!(ANTHROPIC_EFFORTS as readonly string[]).includes(raw)) {
    throw new Error(`ANTHROPIC_EFFORT must be one of ${ANTHROPIC_EFFORTS.join(", ")} (got "${raw}")`);
  }
  return raw as AnthropicEffort;
}

function intFromEnv(env: Env, name: string, fallback: number, min: number, max: number): number {
  const raw = env[name];
  if (raw === undefined || raw.trim() === "") return fallback;
  const value = Number(raw);
  if (!Number.isInteger(value) || value < min || value > max) {
    throw new Error(`${name} must be an integer between ${min} and ${max} (got "${raw}")`);
  }
  return value;
}

export function loadConfig(env: Env = process.env): AppConfig {
  return {
    databaseUrl: nonEmpty(env.DATABASE_URL),
    sql: {
      statementTimeoutMs: intFromEnv(env, "SQL_STATEMENT_TIMEOUT_MS", 5000, 100, 60_000),
      maxRows: intFromEnv(env, "SQL_MAX_ROWS", 200, 1, 5000),
    },
    agent: {
      maxSteps: intFromEnv(env, "AGENT_MAX_STEPS", 10, 1, 30),
    },
    llm: {
      provider: (nonEmpty(env.LLM_PROVIDER) ?? "anthropic").toLowerCase(),
      anthropicApiKey: nonEmpty(env.ANTHROPIC_API_KEY),
      anthropicModel: nonEmpty(env.ANTHROPIC_MODEL) ?? DEFAULT_ANTHROPIC_MODEL,
      anthropicBaseUrl: nonEmpty(env.ANTHROPIC_BASE_URL) ?? "https://api.anthropic.com",
      anthropicEffort: effortFromEnv(env),
      maxTokens: intFromEnv(env, "LLM_MAX_TOKENS", 8192, 256, 64_000),
    },
  };
}
