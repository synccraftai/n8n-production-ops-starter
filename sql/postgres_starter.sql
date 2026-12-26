-- Open-source Starter Schema for n8n Production Ops Starter
CREATE TABLE IF NOT EXISTS idempotency_keys (
    idempotency_key VARCHAR(128) PRIMARY KEY,
    source_system   VARCHAR(64)  NOT NULL,
    status          VARCHAR(24)  NOT NULL CHECK (status IN ('PROCESSING', 'COMPLETED', 'FAILED')),
    payload_json    JSONB        NOT NULL DEFAULT '{}'::jsonb,
    received_at     TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS dead_letter_queue (
    dlq_id        VARCHAR(64)  PRIMARY KEY,
    workflow_name VARCHAR(128) NOT NULL,
    failed_node   VARCHAR(128) NOT NULL,
    error_class   VARCHAR(32)  NOT NULL CHECK (error_class IN ('TRANSIENT_429_5XX', 'PERMANENT_4XX_SCHEMA')),
    error_message TEXT         NOT NULL,
    retry_count   INTEGER      NOT NULL DEFAULT 0,
    max_retries   INTEGER      NOT NULL DEFAULT 3,
    next_retry_at TIMESTAMPTZ,
    payload_json  JSONB        NOT NULL DEFAULT '{}'::jsonb,
    status        VARCHAR(24)  NOT NULL CHECK (status IN ('PENDING_RETRY', 'RETRYING', 'RESOLVED', 'DEAD')),
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
