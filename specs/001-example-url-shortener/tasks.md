---
spec_id: "001"
slug: example-url-shortener
title: "Tasks — Shorten long URLs to compact, resolvable codes"
status: draft
owner: "@your-handle"
created: YYYY-MM-DD
updated: YYYY-MM-DD
---

# Tasks 001 · Shorten long URLs to compact, resolvable codes

> Atomic breakdown of `plan.md`. Each task: 1–4 hours of work. Tighter is better.
> Marking: `[ ]` pending · `[~]` in progress · `[x]` done · `[!]` blocked.

---

## Phase 1 — Scaffolding

### T-001 — Initialize project skeleton

- [ ] **Depends on**: —
- [ ] **DoD**: project builds; `make install`, `make test`, `make lint`, `make run` all succeed (even if no behavior yet).
- **Artifacts**: project manifest, Makefile, lint config, empty test file.

### T-002 — Health endpoints

- [ ] **Depends on**: T-001
- [ ] **DoD**: `GET /healthz` returns 200 with `{ "ok": true }`; `GET /readyz` returns 200 once DB is reachable, 503 otherwise. Integration tests cover both.
- **Artifacts**: handler, route, two tests.

### T-003 — Database migration: `short_codes` table

- [ ] **Depends on**: T-001
- [ ] **Parallel with**: T-002
- [ ] **DoD**: migration creates table with the columns in `plan.md` §6; migration is idempotent; integration test runs migration twice and asserts schema.
- **Artifacts**: migration file, test.

---

## Phase 2 — Shorten path

### T-004 — URL validation

- [ ] **Depends on**: T-001
- [ ] **DoD**: pure function that accepts a string, returns `Ok(parsed)` or `Err(reason)`. Rejects non-http(s), excessively long, IPs in RFC1918/loopback/link-local. Unit tests cover at least 10 cases.
- **Artifacts**: validator module, unit tests.

### T-005 — URL normalization

- [ ] **Depends on**: T-004
- [ ] **DoD**: function returns a canonical string for an input URL: lowercased scheme/host, default port stripped, query parameters sorted, tracking params on a documented allowlist dropped. Property-based test: normalize is idempotent.
- **Artifacts**: normalizer module, unit + property tests.

### T-006 — Code generator

- [ ] **Depends on**: T-001
- [ ] **Parallel with**: T-004, T-005
- [ ] **DoD**: function returns a 6-character URL-safe code using base62. Tested for character set and length. Deterministic via injectable RNG for testing.
- **Artifacts**: generator module, unit tests.

### T-007 — `POST /shorten` endpoint

- [ ] **Depends on**: T-003, T-005, T-006
- [ ] **DoD**:
  - happy path: returns 201 with `{ code, short_url }`
  - same URL twice: same code (idempotent)
  - bad URL: 400 with `{ error }`
  - missing auth: 401
  - integration test against real DB
- **Artifacts**: handler, route, integration tests.

### T-008 — Idempotency under concurrent inserts

- [ ] **Depends on**: T-007
- [ ] **DoD**: integration test fires N concurrent shortens of the same URL; exactly one row exists; all callers receive the same code.
- **Artifacts**: integration test.

---

## Phase 3 — Resolve path

### T-009 — `GET /<code>` endpoint without cache

- [ ] **Depends on**: T-003
- [ ] **DoD**:
  - known code: 301 with `Location` header
  - unknown code: 404
  - integration test covers both
- **Artifacts**: handler, route, integration tests.

### T-010 — Cache integration

- [ ] **Depends on**: T-009
- [ ] **DoD**: resolve checks cache first; on miss, populates cache; cache TTL configurable; test verifies second call does not hit DB (use a counting wrapper).
- **Artifacts**: cache adapter, test.

---

## Phase 4 — Click events

### T-011 — Queue publish (best-effort, non-blocking)

- [ ] **Depends on**: T-009
- [ ] **DoD**: resolve handler publishes a click event after responding; failure to publish does not affect the response; metric `click_queue_publish_failures_total` increments on error.
- **Artifacts**: publisher, test.

### T-012 — Click worker

- [ ] **Depends on**: T-003, T-011
- [ ] **DoD**: worker consumes events from queue, inserts into `clicks` table; handles malformed events by dead-lettering, never blocking.
- **Artifacts**: worker module, integration test.

---

## Phase 5 — Cross-cutting

### T-013 — Structured logging

- [ ] **Depends on**: T-007, T-009
- [ ] **DoD**: every request emits one JSON-line log with `request_id`, `event`, `outcome`, `latency_ms`. URL itself **never** appears in resolve logs (only the code).
- **Artifacts**: middleware, test that captures logs.

### T-014 — Metrics

- [ ] **Depends on**: T-007, T-009
- [ ] **DoD**: all metrics listed in `plan.md` §9 are exposed at `/metrics`; test asserts presence.
- **Artifacts**: instrumentation, test.

### T-015 — Rate limit on `POST /shorten`

- [ ] **Depends on**: T-007
- [ ] **DoD**: per-caller token-bucket; on exhaustion, returns 429 with `Retry-After`; tested.
- **Artifacts**: middleware, test.

### T-016 — OpenAPI document

- [ ] **Depends on**: T-007, T-009
- [ ] **DoD**: `docs/api/openapi.yaml` checked in; CI validates with a schema linter; lists every endpoint, parameter, and error.
- **Artifacts**: OpenAPI YAML, CI check.

---

## Phase 6 — Verification

### T-017 — Load test

- [ ] **Depends on**: T-010, T-012, T-014
- [ ] **DoD**: load script committed; report committed under `docs/`; confirms p95 latency under NFR-001 at target RPS.
- **Artifacts**: script, report.

### T-018 — Security review

- [ ] **Depends on**: T-007, T-009
- [ ] **DoD**: threat model reviewed by security; open-redirect tests pass; signed off in an ADR.
- **Artifacts**: ADR.

### T-019 — Runbook entries

- [ ] **Depends on**: T-013, T-014
- [ ] **DoD**: `docs/runbook.md` has at least two entries for this feature: "all shortens failing" and "resolve latency spike".
- **Artifacts**: runbook updates.

---

## Phase 7 — Release

### T-020 — Changelog

- [ ] **Depends on**: T-017
- [ ] **DoD**: `CHANGELOG.md` updated under `[Unreleased]`.

### T-021 — Canary 5%

- [ ] **Depends on**: T-018, T-019, T-020
- [ ] **DoD**: 5% of traffic for 24h; error rate within SLO; p95 within NFR-001.

### T-022 — Full rollout

- [ ] **Depends on**: T-021
- [ ] **DoD**: 100% of traffic; spec `status: done`.

---

## Progress

| Task | State | Notes |
|---|---|---|
| T-001 | [ ] | |
| T-002 | [ ] | |
| T-003 | [ ] | |
| T-004 | [ ] | |
| T-005 | [ ] | |
| T-006 | [ ] | |
| T-007 | [ ] | |
| T-008 | [ ] | |
| T-009 | [ ] | |
| T-010 | [ ] | |
| T-011 | [ ] | |
| T-012 | [ ] | |
| T-013 | [ ] | |
| T-014 | [ ] | |
| T-015 | [ ] | |
| T-016 | [ ] | |
| T-017 | [ ] | |
| T-018 | [ ] | |
| T-019 | [ ] | |
| T-020 | [ ] | |
| T-021 | [ ] | |
| T-022 | [ ] | |
