import type { Database, DbConnection, RawResult } from "../../src/lib/db/types";

export type Handler = (text: string, values?: unknown[]) => RawResult | Promise<RawResult>;

/**
 * In-memory stand-in for Postgres. Records every statement so tests can
 * assert on the transaction protocol (BEGIN READ ONLY ... ROLLBACK).
 */
export class FakeDatabase implements Database {
  readonly log: string[] = [];
  released: boolean[] = [];
  private handlers: { match: RegExp; handle: Handler }[] = [];

  on(match: RegExp, handle: Handler): this {
    this.handlers.push({ match, handle });
    return this;
  }

  async connect(): Promise<DbConnection> {
    return {
      query: async (text, values) => {
        this.log.push(text);
        if (/^(BEGIN|SET LOCAL|ROLLBACK)/.test(text)) return { rows: [], fields: [] };
        const handler = this.handlers.find((h) => h.match.test(text));
        if (!handler) throw new Error(`FakeDatabase: no handler for query: ${text}`);
        return handler.handle(text, values);
      },
      release: (destroy) => {
        this.released.push(Boolean(destroy));
      },
    };
  }
}

export const field = (name: string, dataTypeID: number) => ({ name, dataTypeID });
export const OID = { INT4: 23, INT8: 20, NUMERIC: 1700, TEXT: 25, DATE: 1082, TIMESTAMPTZ: 1184 } as const;
