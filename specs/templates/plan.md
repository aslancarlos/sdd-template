---
spec_id: NNN
slug: short-kebab-slug
title: "Plan — <same title as spec>"
status: draft
owner: "@your-handle"
created: YYYY-MM-DD
updated: YYYY-MM-DD
---

# Plan NNN · <Title>

> Companion to `spec.md`. Focus: **how**. If you have not read `spec.md`, stop and read it first.

## 1. Solution overview

> One or two paragraphs sketching the approach. Diagram if useful. Implementation language and frameworks belong here.

## 2. Components

| Component | Responsibility | Not responsible for |
|---|---|---|
| … | … | … |

## 3. Execution flow

> Step-by-step description of the main happy path. Include error branches.

```
caller -> ComponentA
       -> ComponentB
       -> response
```

## 4. Decisions and trade-offs

> Each decision is a header. The point of this section is that a reviewer can challenge any individual choice.

### D-001 — <decision>

- **Choice**: …
- **Why**: …
- **Trade-off**: … (what we gave up)
- **Alternatives considered**: …

### D-002 — <decision>

- **Choice**: …
- **Why**: …
- **Trade-off**: …
- **Alternatives considered**: …

## 5. Public contracts

> Endpoints, library exports, message schemas, CLI flags. Stable identifiers go here.

### API

```
GET  /resource/{id}    →   200 OK, ResourceJson
POST /resource         →   201 Created, ResourceJson
```

### Types

```
type Result = { ok: true, value: T } | { ok: false, reason: string }
```

## 6. Data model

> Tables, collections, message types, file formats. Migration considerations.

## 7. Dependencies

| Dependency | Why | Version target |
|---|---|---|
| … | … | … |

## 8. Test strategy

- **Unit**: …
- **Integration**: …
- **End-to-end**: …
- **Performance**: …
- **Security**: …

## 9. Observability

- Logs added: events `…`, with fields `…`
- Metrics added: `…`
- Alerts added: `…`
- Dashboards updated: `…`

## 10. Rollout

1. Step 1 …
2. Step 2 …
3. Canary % → wait N hours → full rollout

## 11. Rollback

> Exact steps to undo this safely. If the change is not reversible, justify why and what compensating controls exist.

## 12. Security review

> Threat model deltas. Anything sensitive being introduced (auth, PII, secrets, third-party services)?

## 13. Open questions for the plan

- [ ] …
- [ ] …
