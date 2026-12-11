/**
 * Minimal database abstraction. The agent tools depend on this interface, not
 * on `pg` directly, so they can be unit-tested with an in-memory fake.
 */

export interface RawField {
  name: string;
  /** Postgres type OID. */
  dataTypeID: number;
}

export interface RawResult {
  rows: unknown[];
  fields: RawField[];
}

export interface DbConnection {
  query(text: string, values?: unknown[], options?: { rowMode?: "array" }): Promise<RawResult>;
  /** Return the connection to the pool. `destroy` discards it (e.g. after a failed ROLLBACK). */
  release(destroy?: boolean): void;
}

export interface Database {
  connect(): Promise<DbConnection>;
}
