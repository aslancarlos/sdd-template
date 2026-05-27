---
spec_id: "001"
slug: example-url-shortener
title: "Plan — Shorten long URLs to compact, resolvable codes"
status: draft
owner: "@your-handle"
created: YYYY-MM-DD
updated: YYYY-MM-DD
---

# Plan 001 · Shorten long URLs to compact, resolvable codes

> Companion to `spec.md`. If you have not read it, stop and read it first.

## 1. Solution overview

A single stateless HTTP service backed by a relational datastore. Two endpoints: `POST /shorten` (auth-gated) and `GET /<code>` (public). Click events are written to a queue and consumed asynchronously by a worker.

```mermaid
flowchart LR
  caller[Authorized caller] -- POST /shorten --> api[API service]
  user[End user] -- GET /code --> api
  api --> db[(Primary DB)]
  api --> queue[(Click queue)]
  queue --> worker[Click worker]
  worker --> db
```

## 2. Components

| Component | Responsibility | Not responsible for |
|---|---|---|
| `api` | HTTP routing, validation, code issuance, lookup | Click analytics, UI |
| `db` | Source of truth: `(code, url, created_at, created_by)` | Hot-path read latency optimization |
| `cache` | Hot lookup of `code → url` for GET path | Source of truth |
| `queue` | Buffer for click events | Synchronous response path |
| `worker` | Persist click events from queue to DB | Real-time aggregation |

## 3. Execution flow

### Shorten path

```
caller -> POST /shorten {url}
       -> validate URL (scheme, host, length, deny list)
       -> normalize URL (canonical form)
       -> SELECT code WHERE normalized_url = ?
            hit -> return existing code
            miss -> generate code, INSERT, return code
       -> log structured event
```

### Resolve path

```
user -> GET /<code>
     -> cache.get(code)
          hit -> 301 Location
          miss -> SELECT url WHERE code = ?
                       hit -> cache.put(code, url); 301 Location
                       miss -> 404
     -> queue.publish(click_event)         # fire-and-forget, bounded buffer
     -> log structured event
```

## 4. Decisions and trade-offs

### D-001 — Relational DB over key-value store

- **Choice**: Postgres-compatible RDBMS.
- **Why**: We need uniqueness constraints on both `code` and `normalized_url`. SQL transactional inserts make idempotent shortening trivial.
- **Trade-off**: Slightly higher per-query latency than a pure KV store, mitigated by the cache.
- **Alternatives**: Redis as primary (lost on flush), DynamoDB (vendor lock, no native unique secondary index).

### D-002 — Random code generation with retry on collision

- **Choice**: Generate 6-character base62 code; on insert conflict, retry up to 3 times, then escalate to 7-character.
- **Why**: 62^6 ≈ 56B addresses, far above expected cardinality. Random codes avoid leaking creation order.
- **Trade-off**: Tiny probability of a 3-retry storm at very high cardinality. Acceptable.
- **Alternatives**: Sequential IDs (leak ordering), hash of URL (no idempotency without normalization first).

### D-003 — Idempotent shortening keyed on *normalized* URL

- **Choice**: Normalize before lookup (lowercase scheme/host, strip default port, sort query parameters, drop tracking params on a small allowlist).
- **Why**: FR-003 requires "same URL → same code". Without normalization, trivial differences create duplicates.
- **Trade-off**: Normalization rules can surprise callers. We document them clearly in the OpenAPI spec.

### D-004 — Async click events via queue

- **Choice**: Publish a click event to a queue; do not block the resolve response.
- **Why**: NFR-001 requires p95 ≤ 50 ms on resolves. Synchronous DB writes per click would not meet this at 1000 RPS.
- **Trade-off**: Brief loss of clicks if the queue or worker is down. Acceptable for analytics use case.
- **Alternatives**: Synchronous insert (latency budget blown), in-process buffer with periodic flush (data loss on crash).

### D-005 — `301 Moved Permanently` over `302 Found`

- **Choice**: `301` for resolved codes.
- **Why**: Allows browsers and CDNs to cache the redirect. Codes are immutable once issued.
- **Trade-off**: A bad code that is later "fixed" cannot be invalidated quickly in browsers. We accept this since codes are never reassigned.

## 5. Public contracts

### API

```
POST /shorten
  Authorization: Bearer <service token>
  Content-Type: application/json
  { "url": "https://example.com/very/long/path?...&..." }

201 Created
  { "code": "aB3xZ9", "short_url": "https://<host>/aB3xZ9" }

400 Bad Request   — invalid URL, scheme not http(s), too long, denied host
401 Unauthorized  — missing / invalid token
429 Too Many Requests — caller exceeded rate limit
```

```
GET /<code>

301 Moved Permanently
  Location: https://example.com/very/long/path?...
  Cache-Control: public, max-age=86400

404 Not Found     — unknown code
410 Gone          — code explicitly revoked (future feature)
```

### Health

```
GET /healthz         → 200 OK if app + DB reachable
GET /readyz          → 200 OK if app ready to serve traffic
```

## 6. Data model

```
CREATE TABLE short_codes (
  code            VARCHAR(10)  PRIMARY KEY,
  url             TEXT         NOT NULL,
  normalized_url  TEXT         NOT NULL UNIQUE,
  created_at      TIMESTAMPTZ  NOT NULL DEFAULT now(),
  created_by      TEXT         NOT NULL,
  revoked_at      TIMESTAMPTZ
);

CREATE INDEX short_codes_normalized_url_idx ON short_codes(normalized_url);

CREATE TABLE clicks (
  id           BIGSERIAL    PRIMARY KEY,
  code         VARCHAR(10)  NOT NULL REFERENCES short_codes(code),
  occurred_at  TIMESTAMPTZ  NOT NULL,
  user_agent   TEXT,
  referrer     TEXT
);

CREATE INDEX clicks_code_occurred_at_idx ON clicks(code, occurred_at);
```

## 7. Dependencies

| Dependency | Why | Version target |
|---|---|---|
| HTTP framework | Routing, middleware | latest stable |
| DB driver | Postgres connectivity | latest stable |
| Queue client | Click event publish | latest stable |
| URL parser | Validation, normalization | stdlib if possible |
| Cache client | Resolve hot path | latest stable |

Per constitution P-007, each addition must be justified in the PR.

## 8. Test strategy

- **Unit**: URL normalization, code generation, deny-list logic.
- **Integration**: real DB in a container; round-trip shorten → resolve; idempotency under concurrent inserts.
- **Property-based**: random URLs in, valid codes out; never two URLs map to the same code unless normalized-equal.
- **Load**: 1000 RPS resolve, 50 RPS shorten for 10 minutes; verify NFR-001.
- **Security**: open-redirect tests (data:, javascript:, file: schemes rejected); rate limit honored.

## 9. Observability

- Logs: events `shorten`, `resolve`, `click`, fields `request_id`, `code`, `outcome`, `latency_ms`.
- Metrics:
  - `shorten_requests_total{outcome=...}`
  - `resolve_requests_total{outcome=...}`
  - `code_collision_retries_total`
  - `click_queue_publish_failures_total`
  - Histograms for latency on both endpoints.
- Alerts: error rate > 1% for 5m; p95 latency above SLO for 10m.

## 10. Rollout

1. PR 1 — DB schema migration (additive only).
2. PR 2 — API skeleton, health endpoints.
3. PR 3 — Shorten endpoint + tests.
4. PR 4 — Resolve endpoint + cache + tests.
5. PR 5 — Click event publishing + worker.
6. PR 6 — Load test results committed; security review.
7. Canary 5% for 24h → 25% for 24h → 100%.

## 11. Rollback

- DB schema is additive — no rollback needed for it.
- App rollback: redeploy the previous image. Cache invalidates naturally on TTL.
- If a code collision storm appears, scale to 7-character generation via a single env var (no migration).

## 12. Security review

- Open redirect: only `http` / `https` schemes; reject IPs that resolve to RFC1918 / loopback / link-local.
- Auth: service token via existing IdP. Tokens are short-lived; rotation procedure in runbook.
- PII: URLs themselves may contain PII. We log the *code*, not the URL, in resolve logs.
- Rate limiting on `POST /shorten` per service identity.

## 13. Open questions for the plan

- [ ] Should we cap URL length? Industry convention is 2048 chars.
- [ ] Cache TTL: 1 hour, 1 day, indefinite? Trade-off: invalidation latency vs. DB load.
- [ ] Do we expose `DELETE /<code>` (revoke) now, or defer?
