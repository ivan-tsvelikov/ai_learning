CREATE TABLE IF NOT EXISTS checkout_attempt_items (
    id UUID PRIMARY KEY,
    checkout_attempt_id UUID NOT NULL REFERENCES checkout_attempts(id),
    product_id UUID NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price_minor NUMERIC(18,0) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_checkout_attempt_items_attempt
    ON checkout_attempt_items (checkout_attempt_id);
