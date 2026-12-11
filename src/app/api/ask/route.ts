import type { AgentEvent } from "@/lib/agent/events";
import { runAgent } from "@/lib/agent/run-agent";
import { createSchemaCache } from "@/lib/agent/tools";
import { loadConfig, type AppConfig } from "@/lib/config";
import { getDatabase } from "@/lib/db/pg";
import type { Database } from "@/lib/db/types";
import { createProvider, type LLMProvider } from "@/lib/llm";
import { encodeNdjson } from "@/lib/ndjson";
import { createRateLimiter } from "@/lib/rate-limit";

// pg needs the Node.js runtime; responses are per-request.
export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const MIN_QUESTION_LENGTH = 3;
const MAX_QUESTION_LENGTH = 500;
const RUN_TIMEOUT_MS = 120_000;

const schemaCache = createSchemaCache();
const rateLimiter = createRateLimiter({ limit: 20, windowMs: 10 * 60_000 });

const jsonError = (status: number, error: string, headers: Record<string, string> = {}) =>
  Response.json({ error }, { status, headers });

type RunSetup =
  | { ok: true; config: AppConfig; provider: LLMProvider; db: Database }
  | { ok: false; error: string };

/** Fail fast (503) with a readable message if the app isn't configured. */
function prepareRun(): RunSetup {
  try {
    const config = loadConfig();
    const provider = createProvider(config);
    if (!config.databaseUrl) return { ok: false, error: "DATABASE_URL is not set." };
    return { ok: true, config, provider, db: getDatabase(config.databaseUrl) };
  } catch (e) {
    return { ok: false, error: (e as Error).message };
  }
}

function clientKey(request: Request): string {
  const forwarded = request.headers.get("x-forwarded-for");
  return forwarded?.split(",")[0]?.trim() || request.headers.get("x-real-ip") || "local";
}

export async function POST(request: Request): Promise<Response> {
  let question: unknown;
  try {
    ({ question } = (await request.json()) as { question?: unknown });
  } catch {
    return jsonError(400, "Request body must be JSON: {\"question\": \"...\"}");
  }
  if (typeof question !== "string") return jsonError(400, "\"question\" must be a string.");
  const trimmed = question.trim();
  if (trimmed.length < MIN_QUESTION_LENGTH || trimmed.length > MAX_QUESTION_LENGTH) {
    return jsonError(400, `Questions must be ${MIN_QUESTION_LENGTH}-${MAX_QUESTION_LENGTH} characters.`);
  }

  const limit = rateLimiter.check(clientKey(request));
  if (!limit.allowed) {
    return jsonError(429, "Too many questions. Please wait a few minutes.", {
      "Retry-After": String(Math.ceil(limit.retryAfterMs / 1000)),
    });
  }

  const setup = prepareRun();
  if (!setup.ok) return jsonError(503, setup.error);
  const { config, provider, db } = setup;

  const signal = AbortSignal.any([request.signal, AbortSignal.timeout(RUN_TIMEOUT_MS)]);
  const encoder = new TextEncoder();

  const stream = new ReadableStream<Uint8Array>({
    async start(controller) {
      let open = true;
      const send = (event: AgentEvent) => {
        if (!open) return;
        try {
          controller.enqueue(encoder.encode(encodeNdjson(event)));
        } catch {
          open = false; // client went away
        }
      };

      const result = await runAgent({
        question: trimmed,
        provider,
        db,
        maxSteps: config.agent.maxSteps,
        maxRows: config.sql.maxRows,
        statementTimeoutMs: config.sql.statementTimeoutMs,
        schemaCache,
        onEvent: send,
        signal,
      });

      // One structured log line per question (no result data, no secrets).
      console.log(
        JSON.stringify({
          event: "agent_run",
          model: result.meta.model,
          stopReason: result.meta.stopReason,
          steps: result.meta.steps,
          durationMs: result.meta.durationMs,
          inputTokens: result.meta.inputTokens,
          outputTokens: result.meta.outputTokens,
          toolCalls: result.toolCalls.map((c) => `${c.name}${c.isError ? ":error" : ""}`),
          questionLength: trimmed.length,
        }),
      );

      if (open) {
        open = false;
        controller.close();
      }
    },
  });

  return new Response(stream, {
    headers: {
      "Content-Type": "application/x-ndjson; charset=utf-8",
      "Cache-Control": "no-cache, no-transform",
      "X-Accel-Buffering": "no",
    },
  });
}
