-- Schema for the Fintech Data Agent demo dataset.
-- Loaded automatically by the postgres image on first start (docker-entrypoint-initdb.d).
--
-- Table and column COMMENTs double as a tiny semantic layer: the agent's
-- describe_table tool returns them, so business definitions ("revenue",
-- "spend", how FX works) live next to the data instead of in the prompt.

CREATE SCHEMA IF NOT EXISTS finance;
COMMENT ON SCHEMA finance IS 'Synthetic card-payments data for a fictional multi-currency fintech.';

CREATE TABLE finance.merchant_categories (
  id   integer PRIMARY KEY,
  name text    NOT NULL UNIQUE,
  mcc  char(4) NOT NULL UNIQUE
);
COMMENT ON TABLE finance.merchant_categories IS 'Merchant categories (e.g. Groceries, Airlines).';
COMMENT ON COLUMN finance.merchant_categories.mcc IS 'ISO 18245 merchant category code.';

CREATE TABLE finance.merchants (
  id          integer PRIMARY KEY,
  name        text    NOT NULL,
  category_id integer NOT NULL REFERENCES finance.merchant_categories (id),
  country     char(2) NOT NULL
);
COMMENT ON TABLE finance.merchants IS 'Businesses where customers spend. Each merchant belongs to one category.';
COMMENT ON COLUMN finance.merchants.country IS 'ISO 3166-1 alpha-2 country code.';

CREATE TABLE finance.customers (
  id         integer     PRIMARY KEY,
  full_name  text        NOT NULL,
  email      text        NOT NULL UNIQUE,
  country    char(2)     NOT NULL,
  segment    text        NOT NULL CHECK (segment IN ('retail', 'premium', 'business')),
  created_at timestamptz NOT NULL
);
COMMENT ON TABLE finance.customers IS 'People and companies holding accounts.';
COMMENT ON COLUMN finance.customers.email IS 'PII - not readable by the agent role.';
COMMENT ON COLUMN finance.customers.country IS 'ISO 3166-1 alpha-2 country of residence.';
COMMENT ON COLUMN finance.customers.segment IS 'One of: retail, premium, business.';
COMMENT ON COLUMN finance.customers.created_at IS 'Signup time (UTC).';

CREATE TABLE finance.accounts (
  id           integer     PRIMARY KEY,
  customer_id  integer     NOT NULL REFERENCES finance.customers (id),
  currency     char(3)     NOT NULL CHECK (currency IN ('USD', 'EUR', 'GBP', 'TRY')),
  account_type text        NOT NULL CHECK (account_type IN ('current', 'savings', 'business')),
  opened_at    timestamptz NOT NULL
);
COMMENT ON TABLE finance.accounts IS 'Customer accounts. A customer can hold several accounts in different currencies.';
COMMENT ON COLUMN finance.accounts.currency IS 'ISO 4217 code: USD, EUR, GBP or TRY. All transactions on the account use this currency.';
COMMENT ON COLUMN finance.accounts.account_type IS 'One of: current, savings, business. Savings accounts have no card transactions.';

CREATE TABLE finance.transactions (
  id             bigint        PRIMARY KEY,
  account_id     integer       NOT NULL REFERENCES finance.accounts (id),
  merchant_id    integer       NOT NULL REFERENCES finance.merchants (id),
  amount         numeric(14,2) NOT NULL CHECK (amount > 0),
  currency       char(3)       NOT NULL,
  fee_amount     numeric(14,2) NOT NULL DEFAULT 0 CHECK (fee_amount >= 0),
  status         text          NOT NULL CHECK (status IN ('completed', 'failed', 'refunded')),
  failure_reason text,
  created_at     timestamptz   NOT NULL,
  CONSTRAINT failure_reason_only_when_failed CHECK ((status = 'failed') = (failure_reason IS NOT NULL))
);
COMMENT ON TABLE finance.transactions IS
  'Card payments from customer accounts to merchants, 2025-01-01..2026-06-30. '
  'Spend/volume = SUM(amount) of completed transactions. Revenue = SUM(fee_amount) of completed transactions. '
  'Amounts are in the account currency; convert with fx_rates before adding up different currencies.';
COMMENT ON COLUMN finance.transactions.amount IS 'Payment amount in the transaction currency (positive).';
COMMENT ON COLUMN finance.transactions.currency IS 'Same as the account currency: USD, EUR, GBP or TRY.';
COMMENT ON COLUMN finance.transactions.fee_amount IS 'Fee revenue we earned, in the transaction currency. 0 unless status = completed.';
COMMENT ON COLUMN finance.transactions.status IS 'One of: completed, failed, refunded.';
COMMENT ON COLUMN finance.transactions.failure_reason IS 'Set only when status = failed: insufficient_funds, card_declined, fraud_suspected or limit_exceeded.';
COMMENT ON COLUMN finance.transactions.created_at IS 'Authorisation time (UTC). Use created_at::date to join fx_rates.';

CREATE INDEX transactions_created_at_idx ON finance.transactions (created_at);
CREATE INDEX transactions_account_id_idx ON finance.transactions (account_id);
CREATE INDEX transactions_merchant_id_idx ON finance.transactions (merchant_id);
CREATE INDEX transactions_status_idx ON finance.transactions (status);
CREATE INDEX accounts_customer_id_idx ON finance.accounts (customer_id);
CREATE INDEX merchants_category_id_idx ON finance.merchants (category_id);

CREATE TABLE finance.fx_rates (
  rate_date   date          NOT NULL,
  currency    char(3)       NOT NULL,
  rate_to_usd numeric(12,6) NOT NULL CHECK (rate_to_usd > 0),
  PRIMARY KEY (rate_date, currency)
);
COMMENT ON TABLE finance.fx_rates IS
  'Daily FX rates, one row per currency per calendar day (USD included with rate 1). '
  'amount_in_usd = amount * rate_to_usd, joining on currency and transactions.created_at::date = rate_date.';
COMMENT ON COLUMN finance.fx_rates.rate_to_usd IS 'Value of one unit of currency in USD on rate_date.';
