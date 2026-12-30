CREATE TABLE IF NOT EXISTS products (
    id UUID PRIMARY KEY,
    unit_price_minor NUMERIC(18,0) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
