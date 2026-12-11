#!/usr/bin/env bash
# Creates the dedicated read-only role the agent connects as.
# Runs after 01-schema.sql and 02-seed.sql (docker-entrypoint-initdb.d order).
#
# Defence in depth: even if the app-level SQL validator were bypassed, this
# role cannot write, cannot see PII columns, and has hard time limits.
set -Eeo pipefail

AGENT_DB_USER="${AGENT_DB_USER:-agent_reader}"
: "${AGENT_DB_PASSWORD:?AGENT_DB_PASSWORD must be set}"
: "${POSTGRES_USER:?POSTGRES_USER must be set}"
: "${POSTGRES_DB:?POSTGRES_DB must be set}"

psql -v ON_ERROR_STOP=1 \
  --username "$POSTGRES_USER" \
  --dbname "$POSTGRES_DB" \
  -v agent_user="$AGENT_DB_USER" \
  -v agent_password="$AGENT_DB_PASSWORD" \
  -v db_name="$POSTGRES_DB" <<'EOSQL'
CREATE ROLE :"agent_user" LOGIN PASSWORD :'agent_password'
  NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS NOINHERIT
  CONNECTION LIMIT 20;

-- Nothing by default: no TEMP tables, nothing in public.
REVOKE ALL ON DATABASE :"db_name" FROM PUBLIC;
GRANT CONNECT ON DATABASE :"db_name" TO :"agent_user";
REVOKE ALL ON SCHEMA public FROM PUBLIC;

-- Read access to the finance schema only.
GRANT USAGE ON SCHEMA finance TO :"agent_user";
GRANT SELECT ON
  finance.merchant_categories,
  finance.merchants,
  finance.accounts,
  finance.transactions,
  finance.fx_rates
TO :"agent_user";
-- Column-level grant: customers.email (PII) is deliberately NOT readable.
GRANT SELECT (id, full_name, country, segment, created_at) ON finance.customers TO :"agent_user";

-- Session defaults enforced by the server, whatever the client sends.
ALTER ROLE :"agent_user" SET default_transaction_read_only = on;
ALTER ROLE :"agent_user" SET statement_timeout = '5s';
ALTER ROLE :"agent_user" SET lock_timeout = '1s';
ALTER ROLE :"agent_user" SET idle_in_transaction_session_timeout = '15s';
ALTER ROLE :"agent_user" SET search_path = finance;
ALTER ROLE :"agent_user" SET timezone = 'UTC';
EOSQL

echo "Created read-only role '$AGENT_DB_USER'."
