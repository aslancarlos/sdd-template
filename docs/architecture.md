# Architecture

> High-level system view. Big-picture only — implementation detail lives in code and specs.
> Last reviewed: YYYY-MM-DD.

## Context

> One paragraph: what does this system do, for whom, and where does it sit in the larger landscape?

**Example**: This service exposes an HTTP API that lets internal teams shorten long URLs to compact slugs and resolve those slugs back. It is consumed by the marketing CMS and by mobile clients. It does not own user identity; it relies on the corporate IdP.

## C4 — context diagram

```
        +-----------+         +--------------------+         +--------------------+
        |  Browser  | -----> |  Web app (CMS)     | -----> |  Shortener service |
        +-----------+         +--------------------+         +-----+--------------+
                                                                   |
                              +--------------------+               |
                              |  Mobile client     | --------------+
                              +--------------------+               |
                                                                   v
                                                          +-------------------+
                                                          |  Datastore        |
                                                          +-------------------+
```

> Tip: keep diagrams in plain ASCII or in Mermaid so they diff well in git. PNGs go stale and are invisible in PRs.

## C4 — container diagram

```mermaid
flowchart LR
  client[Client app] -- HTTPS --> api[API server]
  api --> cache[(Cache)]
  api --> db[(Primary DB)]
  api --> queue[(Async queue)]
  queue --> worker[Background worker]
  worker --> db
```

## Components

| Component | Responsibility | Not responsible for |
|---|---|---|
| API server | Validates requests, returns responses, emits events | Auth (delegated to IdP), long-running work |
| Background worker | Async jobs, retries, scheduled tasks | Synchronous request paths |
| Cache | Hot-path lookups, dedupe | Source of truth |
| Datastore | Source of truth, durable state | Business logic |

## Data flow — read path

1. Client sends request.
2. API server authenticates via IdP-issued token.
3. API server checks cache; on miss, queries datastore.
4. Response is returned and (optionally) cached.

## Data flow — write path

1. Client sends request.
2. API server validates payload and authorization.
3. API server writes to datastore (single transaction).
4. API server publishes an event to the queue.
5. Worker(s) react asynchronously.

## Key decisions

> See [`./decisions/`](./decisions/) for the full set of ADRs.

- We separate sync and async concerns to keep latency bounded.
- We treat the datastore as the source of truth; the cache is best-effort.
- We do not own identity; we trust the IdP-issued token.

## Non-goals

> What this system *deliberately* will not do. Citing these here prevents scope creep.

- Multi-tenant data isolation.
- Real-time analytics.
- Offline / disconnected operation.

## Cross-cutting concerns

### Observability

- **Logs**: structured JSON-line, with `request_id`, `user_id` (when applicable), `latency_ms`, `outcome`.
- **Metrics**: golden signals (rate, errors, duration, saturation) per endpoint.
- **Traces**: propagate `traceparent` across service boundaries.

### Security

- TLS everywhere (no plaintext between services).
- Secrets via the secret manager, never via env in production manifests.
- Principle of least privilege on IAM roles and DB grants.
- Threat model documented in an ADR.

### Failure modes

| Failure | Behavior |
|---|---|
| Cache unavailable | Degrade to direct datastore reads |
| Datastore unavailable | Fail closed; return 503 |
| Queue unavailable | Buffer in memory with bounded size, then 503 |
| Dependency timeout | Configurable per call; default 3s |

### Capacity

- Sized for `<X>` RPS sustained, `<Y>` RPS peak.
- Scaling unit: stateless API server, horizontal.
- Datastore is vertically scaled; bound is `<Z>` IOPS.

## Open questions

> What we have not decided yet. Each should have an owner and a target date.

- [ ] Multi-region active/active vs. active/passive?
- [ ] Schema migration strategy under load?
