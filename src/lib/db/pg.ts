import pg from "pg";
import type { Database, DbConnection } from "./types";

// Return DATE / TIMESTAMP / TIMESTAMPTZ as the text Postgres sends instead of
// JS Date objects: a Date built in the server's local timezone can silently
// shift a day. BIGINT (e.g. COUNT(*)) becomes a number when it is safe to.
// NUMERIC stays a string so money is never rounded through a float.
const OID = { INT8: 20, DATE: 1082, TIMESTAMP: 1114, TIMESTAMPTZ: 1184 } as const;
pg.types.setTypeParser(OID.DATE, (v: string) => v);
pg.types.setTypeParser(OID.TIMESTAMP, (v: string) => v);
pg.types.setTypeParser(OID.TIMESTAMPTZ, (v: string) => v);
pg.types.setTypeParser(OID.INT8, (v: string) => {
  const n = Number(v);
  return Number.isSafeInteger(n) ? n : v;
});

function wrapClient(client: pg.PoolClient): DbConnection {
  return {
    async query(text, values, options) {
      const res =
        options?.rowMode === "array"
          ? await client.query({ text, values, rowMode: "array" })
          : await client.query({ text, values });
      return {
        rows: res.rows,
        fields: res.fields.map((f) => ({ name: f.name, dataTypeID: f.dataTypeID })),
      };
    },
    release: (destroy) => client.release(destroy),
  };
}

export function createPgDatabase(connectionString: string): Database & { end(): Promise<void> } {
  const pool = new pg.Pool({
    connectionString,
    max: 5,
    idleTimeoutMillis: 30_000,
    connectionTimeoutMillis: 5_000,
    application_name: "fintech-data-agent",
  });
  // An idle client erroring (e.g. DB restart) must not crash the process.
  pool.on("error", (err) => console.error("[db] idle client error:", err.message));

  return {
    connect: async () => wrapClient(await pool.connect()),
    end: () => pool.end(),
  };
}

// Reuse one pool per process (and across Next.js dev hot reloads).
const globalForDb = globalThis as unknown as { __fintechDb?: { url: string; db: Database } };

export function getDatabase(connectionString: string): Database {
  const cached = globalForDb.__fintechDb;
  if (cached && cached.url === connectionString) return cached.db;
  const db = createPgDatabase(connectionString);
  globalForDb.__fintechDb = { url: connectionString, db };
  return db;
}
