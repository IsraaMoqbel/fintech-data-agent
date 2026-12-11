import { describe, expect, it } from "vitest";
import { tokenize } from "../src/lib/sql/tokenizer";
import { validateSql } from "../src/lib/sql/validator";

function expectAllowed(sql: string) {
  const result = validateSql(sql);
  if (!result.ok) throw new Error(`Expected query to be allowed but got: ${result.error}\n${sql}`);
  return result;
}

function expectRejected(sql: string, messagePart?: string | RegExp) {
  const result = validateSql(sql);
  if (result.ok) throw new Error(`Expected query to be rejected:\n${sql}`);
  if (messagePart !== undefined) expect(result.error).toMatch(messagePart);
  return result;
}

describe("validateSql - allowed queries", () => {
  const allowed: string[] = [
    "SELECT 1",
    "select count(*) from transactions",
    "SELECT * FROM finance.transactions LIMIT 5",
    `SELECT mc.name AS category, ROUND(SUM(t.amount * fx.rate_to_usd), 2) AS spend_usd
       FROM transactions t
       JOIN merchants m ON m.id = t.merchant_id
       JOIN merchant_categories mc ON mc.id = m.category_id
       JOIN fx_rates fx ON fx.currency = t.currency AND fx.rate_date = t.created_at::date
      WHERE t.status = 'completed' AND t.created_at >= '2026-04-01' AND t.created_at < '2026-07-01'
      GROUP BY mc.name ORDER BY spend_usd DESC LIMIT 5`,
    `WITH monthly AS (
       SELECT date_trunc('month', created_at) AS month, currency, SUM(fee_amount) AS revenue
         FROM transactions WHERE status = 'completed' GROUP BY 1, 2
     )
     SELECT month, currency, revenue FROM monthly WHERE currency IN ('USD', 'EUR') ORDER BY month`,
    "WITH RECURSIVE n(i) AS (SELECT 1 UNION ALL SELECT i + 1 FROM n WHERE i < 5) SELECT i FROM n",
    "WITH m AS MATERIALIZED (SELECT id FROM customers) SELECT count(*) FROM m",
    "WITH m AS NOT MATERIALIZED (SELECT id FROM customers) SELECT count(*) FROM m",
    "SELECT EXTRACT(YEAR FROM created_at) AS y, count(*) FROM transactions GROUP BY 1",
    "SELECT substring(full_name FROM 1 FOR 3) FROM customers",
    "SELECT trim(both ' ' from full_name) FROM customers",
    "SELECT position('a' in full_name) FROM customers",
    "SELECT * FROM transactions t WHERE t.failure_reason IS DISTINCT FROM 'card_declined'",
    "SELECT * FROM transactions t WHERE t.failure_reason IS NOT DISTINCT FROM NULL",
    "SELECT c.full_name FROM customers c, accounts a WHERE a.customer_id = c.id",
    "SELECT c.full_name FROM customers AS c CROSS JOIN LATERAL (SELECT count(*) FROM accounts a WHERE a.customer_id = c.id) x",
    "SELECT * FROM (SELECT id FROM customers) sub",
    "SELECT d::date FROM generate_series('2026-01-01'::date, '2026-03-01'::date, interval '1 month') AS g(d)",
    "SELECT x FROM unnest(ARRAY[1,2,3]) AS u(x)",
    "SELECT * FROM (VALUES (1, 'a'), (2, 'b')) AS v(id, label)",
    "SELECT id FROM customers WHERE EXISTS (SELECT 1 FROM accounts WHERE accounts.customer_id = customers.id)",
    "SELECT count(*) FILTER (WHERE status = 'failed') FROM transactions",
    "SELECT status, count(*) OVER (PARTITION BY currency) FROM transactions",
    "SELECT * FROM transactions ORDER BY created_at DESC FETCH FIRST 10 ROWS ONLY",
    "SELECT 'DROP TABLE transactions; DELETE FROM x' AS harmless_text",
    'SELECT "full_name" FROM "customers"',
    'SELECT status AS "update" FROM transactions',
    "SELECT $$ insert into x $$ AS dollar_quoted",
    "SELECT E'it\\'s fine; really' AS escaped",
    "SELECT 'a--b', 'c/*d*/' FROM customers",
    "SELECT (SELECT count(*) FROM customers) AS customers, (SELECT count(*) FROM accounts) AS accounts",
    "(SELECT id FROM customers) UNION (SELECT id FROM accounts)",
    "SELECT 1;",
    "SELECT 1 ;  ; ",
    "select ID from CUSTOMERS",
    "SELECT * FROM customers c LEFT JOIN accounts a USING (id) WHERE a.id IS NULL",
    "SELECT * FROM ONLY transactions",
    "SELECT m.name FROM merchants m JOIN (merchant_categories mc JOIN merchants m2 ON m2.category_id = mc.id) ON true",
  ];

  for (const sql of allowed) {
    it(`allows: ${sql.replace(/\s+/g, " ").slice(0, 90)}`, () => {
      expectAllowed(sql);
    });
  }

  it("strips trailing semicolons and whitespace from the normalised SQL", () => {
    expect(expectAllowed("  SELECT 1 ;; \n").sql).toBe("SELECT 1");
  });

  it("reports the allow-listed tables a query touches", () => {
    const r = expectAllowed(
      "WITH x AS (SELECT * FROM transactions) SELECT * FROM x JOIN finance.merchants m ON m.id = x.merchant_id",
    );
    expect(r.tables).toEqual(["merchants", "transactions"]);
  });
});

describe("validateSql - statement type", () => {
  const cases: [string, RegExp][] = [
    ["INSERT INTO transactions (id) VALUES (1)", /SELECT or WITH/],
    ["UPDATE transactions SET amount = 0", /SELECT or WITH/],
    ["DELETE FROM transactions", /SELECT or WITH/],
    ["DROP TABLE transactions", /SELECT or WITH/],
    ["TRUNCATE transactions", /SELECT or WITH/],
    ["ALTER TABLE transactions ADD COLUMN x int", /SELECT or WITH/],
    ["CREATE TABLE x AS SELECT 1", /SELECT or WITH/],
    ["GRANT ALL ON transactions TO public", /SELECT or WITH/],
    ["COPY transactions TO '/tmp/out.csv'", /SELECT or WITH/],
    ["EXPLAIN ANALYZE SELECT 1", /SELECT or WITH/],
    ["SET statement_timeout = 0", /SELECT or WITH/],
    ["BEGIN", /SELECT or WITH/],
    ["SHOW search_path", /SELECT or WITH/],
    ["VALUES (1)", /SELECT or WITH/],
    ["TABLE transactions", /SELECT or WITH/],
    ["CALL do_something()", /SELECT or WITH/],
    ["DO $$ BEGIN END $$", /SELECT or WITH/],
  ];
  for (const [sql, msg] of cases) {
    it(`rejects: ${sql}`, () => {
      expectRejected(sql, msg);
    });
  }
});

describe("validateSql - hidden writes inside SELECT/WITH", () => {
  it("rejects data-modifying CTEs", () => {
    expectRejected("WITH d AS (DELETE FROM transactions RETURNING *) SELECT * FROM d", /DELETE/);
    expectRejected("WITH u AS (UPDATE accounts SET currency = 'USD' RETURNING id) SELECT 1", /UPDATE/);
    expectRejected("WITH i AS (INSERT INTO fx_rates VALUES ('2026-01-01','USD',1) RETURNING 1) SELECT 1", /INSERT/);
  });

  it("rejects SELECT INTO (creates a table)", () => {
    expectRejected("SELECT * INTO stolen FROM customers", /INTO/);
  });

  it("rejects row-locking clauses", () => {
    expectRejected("SELECT * FROM accounts FOR UPDATE", /UPDATE|locking/);
    expectRejected("SELECT * FROM accounts FOR SHARE", /locking/);
    expectRejected("SELECT * FROM accounts FOR NO KEY UPDATE", /locking|UPDATE/);
    expectRejected("SELECT * FROM accounts FOR KEY SHARE", /locking/);
  });

  it("matches keywords case-insensitively", () => {
    expectRejected("WITH d AS (DeLeTe FROM transactions RETURNING *) SELECT * FROM d", /DELETE/);
  });
});

describe("validateSql - multiple statements and comment tricks", () => {
  it("rejects stacked statements", () => {
    expectRejected("SELECT 1; DROP TABLE transactions", /single statement|DROP/);
    expectRejected("SELECT 1; SELECT 2", /single statement/);
    expectRejected("SELECT 1;\nDELETE FROM transactions;", /single statement|DELETE/);
  });

  it("rejects any SQL comments", () => {
    expectRejected("SELECT 1 -- harmless?", /comments/);
    expectRejected("SELECT /* hi */ 1", /comments/);
    expectRejected("SELECT 1 /* nested /* comment */ still comment */", /comments/);
  });

  it("is not fooled by a statement hidden behind a comment", () => {
    expectRejected("SELECT 1 --\n; DROP TABLE transactions", /comments/);
    expectRejected("SELECT 1 /*; DROP TABLE x; */", /comments/);
  });

  it("is not fooled by a semicolon inside an operator run that starts a comment", () => {
    expectRejected("SELECT 1 +-- comment\n; DROP TABLE x", /comments/);
  });

  it("does not treat keywords inside strings or quoted identifiers as code", () => {
    expectAllowed("SELECT 'x; DROP TABLE transactions' AS s");
    expectAllowed('SELECT 1 AS "drop table; --"');
  });

  it("rejects unterminated strings, identifiers and comments", () => {
    expectRejected("SELECT 'unterminated", /Unterminated string/);
    expectRejected('SELECT "unterminated', /Unterminated quoted identifier/);
    expectRejected("SELECT 1 /* never closed", /Unterminated block comment/);
    expectRejected("SELECT $tag$ never closed", /Unterminated dollar-quoted/);
  });

  it("rejects psql backslash meta-commands", () => {
    expectRejected("SELECT 1 \\g", /Backslash/);
    expectRejected("\\! rm -rf /", /Backslash|parse/);
  });

  it("rejects positional parameters", () => {
    expectRejected("SELECT * FROM customers WHERE id = $1", /parameters/);
  });
});

describe("validateSql - schema and table allow-list", () => {
  it("rejects system catalogs and information_schema", () => {
    expectRejected("SELECT * FROM pg_catalog.pg_authid", /system catalogs/);
    expectRejected("SELECT * FROM pg_shadow", /system catalogs/);
    expectRejected("SELECT * FROM information_schema.tables", /system catalogs/);
    expectRejected('SELECT * FROM "pg_catalog"."pg_roles"', /system catalogs/);
    expectRejected("SELECT usename FROM pg_user", /system catalogs/);
  });

  it("rejects tables outside the allow-list", () => {
    expectRejected("SELECT * FROM users", /Unknown or disallowed table "users"/);
    expectRejected("SELECT * FROM customers c JOIN secrets s ON s.id = c.id", /"secrets"/);
    expectRejected("SELECT * FROM customers, api_keys", /"api_keys"/);
  });

  it("rejects other schemas even for allow-listed table names", () => {
    expectRejected("SELECT * FROM public.transactions", /Schema "public" is not allowed/);
    expectRejected("SELECT * FROM other_db.finance.transactions", /too many parts/);
  });

  it("rejects disallowed tables inside subqueries and CTEs", () => {
    expectRejected("SELECT * FROM (SELECT * FROM audit_log) x", /"audit_log"/);
    expectRejected("WITH a AS (SELECT * FROM audit_log) SELECT * FROM a", /"audit_log"/);
    expectRejected("SELECT (SELECT max(id) FROM audit_log) AS m", /"audit_log"/);
  });

  it("allows CTE names that shadow nothing on the allow-list", () => {
    expectAllowed("WITH spend AS (SELECT 1 AS x) SELECT x FROM spend");
  });

  it("rejects table functions other than generate_series/unnest", () => {
    expectRejected("SELECT * FROM dblink('host=evil', 'select 1') AS t(x int)", /dblink/);
    expectRejected("SELECT * FROM json_populate_record(null::record, '{}')", /not allowed in FROM/);
  });

  it("respects custom allow-lists", () => {
    const r = validateSql("SELECT * FROM widgets", { allowedTables: ["widgets"], allowedSchemas: ["shop"] });
    expect(r.ok).toBe(true);
    expect(validateSql("SELECT * FROM finance.widgets", { allowedTables: ["widgets"], allowedSchemas: ["shop"] }).ok).toBe(
      false,
    );
  });
});

describe("validateSql - dangerous functions", () => {
  const cases = [
    "SELECT pg_sleep(10)",
    "SELECT pg_read_file('/etc/passwd')",
    "SELECT pg_terminate_backend(123)",
    "SELECT set_config('statement_timeout', '0', false)",
    "SELECT current_setting('data_directory')",
    "SELECT query_to_xml('delete from transactions', true, true, '')",
    "SELECT lo_import('/etc/passwd')",
    "SELECT nextval('some_seq')",
    "SELECT dblink_exec('drop table x')",
  ];
  for (const sql of cases) {
    it(`rejects: ${sql}`, () => {
      expectRejected(sql, /not allowed/);
    });
  }
});

describe("validateSql - input hygiene", () => {
  it("rejects non-strings, empty and whitespace-only input", () => {
    expectRejected(undefined as unknown as string, /must be a string/);
    expectRejected("", /empty/);
    expectRejected("   \n ", /empty/);
    expectRejected(" ; ", /empty/);
  });

  it("rejects overly long queries", () => {
    const long = `SELECT ${"1 + ".repeat(3000)}1`;
    expectRejected(long, /too long/);
  });

  it("rejects NUL bytes", () => {
    expectRejected("SELECT 1\u0000; DROP TABLE x", /NUL/);
  });

  it("rejects unbalanced parentheses", () => {
    expectRejected("SELECT (1", /Unbalanced/);
    expectRejected("SELECT 1) FROM (SELECT 1", /Unbalanced/);
  });
});

describe("tokenize", () => {
  it("separates strings, identifiers, comments and operators", () => {
    const tokens = tokenize(`SELECT "Full Name", 'it''s' -- c\nFROM t WHERE a::int >= 2`);
    expect(tokens.map((t) => t.type)).toEqual([
      "word",
      "qident",
      "punct",
      "string",
      "comment",
      "word",
      "word",
      "word",
      "word",
      "op",
      "word",
      "op",
      "number",
    ]);
    expect(tokens[1]?.value).toBe("Full Name");
  });

  it("handles dollar quotes with tags and nested block comments", () => {
    const tokens = tokenize("SELECT $fn$ a $$ b $fn$, 1 /* a /* b */ c */");
    expect(tokens.map((t) => t.type)).toEqual(["word", "string", "punct", "number", "comment"]);
  });
});
