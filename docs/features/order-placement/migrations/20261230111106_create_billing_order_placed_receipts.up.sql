CREATE TABLE IF NOT EXISTS billing_order_placed_receipts (
    event_id UUID PRIMARY KEY,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
