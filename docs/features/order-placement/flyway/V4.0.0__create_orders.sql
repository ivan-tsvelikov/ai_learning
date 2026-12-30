CREATE TABLE IF NOT EXISTS orders (
    id UUID PRIMARY KEY,
    checkout_attempt_id UUID NOT NULL REFERENCES checkout_attempts(id),
    agreed_summary_version BIGINT NOT NULL,
    total_minor NUMERIC(18,0) NOT NULL,
    status VARCHAR(16) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_orders_checkout_attempt_id UNIQUE (checkout_attempt_id)
);
