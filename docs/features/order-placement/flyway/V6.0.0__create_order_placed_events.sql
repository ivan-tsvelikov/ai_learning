CREATE TABLE IF NOT EXISTS order_placed_events (
    id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(id),
    payload JSONB NOT NULL,
    delivery_status VARCHAR(16) NOT NULL,
    attempt_count SMALLINT NOT NULL,
    next_attempt_at TIMESTAMPTZ NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_order_placed_events_order_id UNIQUE (order_id)
);

CREATE INDEX IF NOT EXISTS idx_order_placed_events_due
    ON order_placed_events (next_attempt_at, id)
    WHERE delivery_status = 'PENDING';
