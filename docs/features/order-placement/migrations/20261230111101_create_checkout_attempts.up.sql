CREATE TABLE IF NOT EXISTS checkout_attempts (
    id UUID PRIMARY KEY,
    account_id UUID NULL,
    guest_secret_verifier BYTEA NULL,
    summary_version BIGINT NOT NULL,
    total_minor NUMERIC(18,0) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
