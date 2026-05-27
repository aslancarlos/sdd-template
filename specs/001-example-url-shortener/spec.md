---
spec_id: "001"
slug: example-url-shortener
title: "Shorten long URLs to compact, resolvable codes"
status: draft
owner: "@your-handle"
created: YYYY-MM-DD
updated: YYYY-MM-DD
links:
  - "../constitution.md"
  - "../../docs/architecture.md"
  - "../../docs/decisions/0002-use-spec-driven-development.md"
---

# Spec 001 · Shorten long URLs to compact, resolvable codes

> **This is an example.** It is intentionally generic so anyone forking the template can replace it with their first real spec. Read it, then delete or replace it.

## 1. Problem / motivation

Marketing and internal teams paste very long URLs into chat, emails, and printed materials. Long URLs:

- Get truncated by clients, breaking links.
- Are hard to type or QR-encode at small sizes.
- Leak querystring parameters into screenshots.

Existing third-party shorteners are usable but introduce a privacy concern (the third party sees every click) and a dependency we cannot operate during incidents.

We want a small, owned service that turns a long URL into a compact code (e.g., `aB3xZ9`) and resolves it back.

## 2. Desired outcome

After this lands, any authorized internal caller can convert a long URL to a short code in **under 100 ms p95** and any user can resolve a short code in **under 50 ms p95**.

## 3. User stories

- As a **marketing manager**, I want to shorten a campaign URL so that it fits in a printed flyer's QR code.
- As an **app developer**, I want to embed short codes in mobile deep links so that they survive copy-paste.
- As an **incident responder**, I want shortened links to keep working when our analytics provider is down.

## 4. Functional requirements

- **FR-001** — `POST /shorten` accepts `{ "url": "<absolute http or https URL>" }` and returns `{ "code": "<6-10 char slug>", "short_url": "https://<host>/<code>" }`.
- **FR-002** — `GET /<code>` returns `301 Moved Permanently` with `Location: <original URL>` for known codes, `404 Not Found` otherwise.
- **FR-003** — Shortening the same URL twice **does not** produce two codes; the existing code is returned.
- **FR-004** — Codes are URL-safe (alphanumeric, no `+/=`), 6–10 characters, case-sensitive.
- **FR-005** — Invalid URL inputs return `400 Bad Request` with a JSON `{ "error": "<reason>" }` body.
- **FR-006** — Each resolution emits a `click` event with `code`, `timestamp`, `user_agent`, and `referrer`.

## 5. Non-functional requirements

- **NFR-001 · Latency** — `POST /shorten` p95 ≤ 100 ms; `GET /<code>` p95 ≤ 50 ms.
- **NFR-002 · Availability** — 99.9% monthly for the resolve path; 99.5% for the shorten path.
- **NFR-003 · Durability** — Once a code is issued and acknowledged, it is resolvable for at least 5 years.
- **NFR-004 · Security** — Only authorized internal callers may shorten; resolution is public. No open redirect (only `http`/`https` schemes; deny known phishing patterns).
- **NFR-005 · Observability** — Every request emits a structured log line with `request_id`, `outcome`, `latency_ms`, `code` (when applicable).
- **NFR-006 · Capacity** — Sized for 1000 RPS sustained resolves, 50 RPS sustained shortens.

## 6. Out of scope

- User-facing UI (this spec covers the API only).
- Custom / vanity codes — possibly a follow-up spec.
- Click analytics dashboards — events are emitted; the dashboard is a separate concern.
- Multi-tenant isolation (single internal org for now).
- Bulk shorten endpoint — defer until we see real demand.

## 7. Acceptance criteria

- [ ] FR-001 to FR-006 are each covered by at least one automated test.
- [ ] NFR-001 verified by a load test report committed to `docs/`.
- [ ] Runbook entry in `docs/runbook.md` for "all shortens failing" and "resolve latency spike".
- [ ] Public OpenAPI document committed at `docs/api/openapi.yaml`.
- [ ] `CHANGELOG.md` entry under `[Unreleased]` describing the new endpoints.
- [ ] Security review approving the open-redirect mitigation.

## 8. Risks & open questions

| ID | Risk / question | Owner | Resolve by |
|---|---|---|---|
| Q-1 | Authentication mechanism for `POST /shorten` — reuse existing IdP or a service token? | @owner | YYYY-MM-DD |
| Q-2 | What is the deny list for "phishing-like" URLs? Curated, or third-party? | @owner | YYYY-MM-DD |
| R-1 | Code collisions at scale — at what cardinality does our 6-char alphabet exhaust? | @owner | before approval |
| R-2 | Click events at 1000 RPS could saturate the queue — buffer needed? | @owner | before approval |

## 9. Dependencies

- IdP must support service-to-service tokens (already in place).
- An async queue is available for click events (see `docs/architecture.md`).

## 10. References

- [`../../docs/architecture.md`](../../docs/architecture.md)
- ADR [`0002-use-spec-driven-development`](../../docs/decisions/0002-use-spec-driven-development.md)
- Prior art: <https://en.wikipedia.org/wiki/URL_shortening>
