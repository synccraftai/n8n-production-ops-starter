# n8n Production Ops Starter

![License: MIT](https://img.shields.io/badge/License-MIT-2dd4bf.svg)
![n8n Workflows](https://img.shields.io/badge/n8n-Inactive%20Templates-a78bfa.svg)

Open-source reliability starter templates for **n8n**: stop duplicate webhook execution with an **HMAC idempotency gateway** and stop losing failed events with a **global dead-letter queue (DLQ)** featuring `1m → 5m → 30m` exponential backoff.

![n8n Production Reliability Architecture](assets/architecture.png)

## Included Workflows (All Default Inactive)
1. `workflows/01_Idempotency_Webhook_Gateway.json` — HMAC-SHA256 verification, deterministic `idempotency_key`, `200 Duplicate Ignored` vs. `202 Accepted`.
2. `workflows/02_Global_Error_DLQ_Starter.json` — Global Error Trigger classifying `TRANSIENT_429_5XX` vs. `PERMANENT_4XX_SCHEMA`, exponential backoff, and manual replay webhook.
3. `sql/postgres_starter.sql` — Starter PostgreSQL DDL (`idempotency_keys`, `dead_letter_queue`).

## Quickstart & Verification

```bash
python verify_workflows.py
```

1. Import both JSONs into your n8n workspace (they ship `active: false`).
2. Replace `REPLACE_WITH_YOUR_CREDENTIAL_ID` placeholders with your own credentials.
3. Set `GATEWAY_HMAC_SECRET`, `IDEMPOTENCY_STORE_URL`, `DLQ_STORE_URL`, and `MAIN_WORKER_WEBHOOK_URL`.

## Upgrade to Full 4-Workflow Production Ops Pack ($49)

Need the **LLM Token Budget Circuit Breaker** (80% soft-warn fallback + 100% hard trip) and **24h Daily SLA Ops Digest** (Slack + Email + Google Sheets CSV templates + Production Runbook)?

Explore the full pack at **[https://synccraftai.xyz/store/](https://synccraftai.xyz/store/)**.

Contact: `hello@synccraftai.xyz`
