import { loadConfig } from "@/lib/config";
import { getDatabase } from "@/lib/db/pg";
import { withReadOnlyTransaction } from "@/lib/sql/executor";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

/** Liveness + readiness: is the database reachable and is an LLM key configured? */
export async function GET(): Promise<Response> {
  const config = loadConfig();
  let database: "up" | "down" | "not_configured" = "not_configured";

  if (config.databaseUrl) {
    try {
      await withReadOnlyTransaction(getDatabase(config.databaseUrl), 2000, (conn) => conn.query("SELECT 1"));
      database = "up";
    } catch {
      database = "down";
    }
  }

  const llmConfigured = config.llm.provider === "anthropic" && Boolean(config.llm.anthropicApiKey);
  const ok = database === "up";
  return Response.json(
    { ok, database, llm: llmConfigured ? "configured" : "missing_api_key", model: config.llm.anthropicModel },
    { status: ok ? 200 : 503 },
  );
}
