---
spec_id: NNN
slug: short-kebab-slug
title: "Single-sentence title in present tense"
status: draft            # draft | approved | implementing | done | archived | superseded
owner: "@your-handle"
created: YYYY-MM-DD
updated: YYYY-MM-DD
links:
  - "../constitution.md"
  - "../../docs/architecture.md"
---

# Spec NNN · <Title>

> **How to read this file**: every section is required. Replace examples with your content. If a section truly does not apply, write `n/a` with a one-line reason.

## 1. Problem / motivation

> Who hurts? What is the pain? Why now? Be concrete — name the user, the workflow, the recent incident, the upcoming deadline.

## 2. Desired outcome

> One sentence in the form "After this lands, **X** can do **Y** in **Z** time / with **Z** guarantee."

## 3. User stories

> Bullet list of "As a X, I want Y so that Z."

- As a …, I want … so that …
- As a …, I want … so that …

## 4. Functional requirements

> Numbered, testable. Each one must be verifiable by a test or inspection.

- **FR-001** — …
- **FR-002** — …
- **FR-003** — …

## 5. Non-functional requirements

> Latency, availability, durability, security, observability, accessibility, compatibility.

- **NFR-001 · Latency** — …
- **NFR-002 · Availability** — …
- **NFR-003 · Security** — …
- **NFR-004 · Observability** — …

## 6. Out of scope

> What this spec *deliberately* will not cover. Cite future specs if you expect to revisit.

- …
- …

## 7. Acceptance criteria

> Binary checks. When all are true, the spec is `done`.

- [ ] All FRs covered by automated tests
- [ ] NFR targets measured and documented in `docs/architecture.md`
- [ ] Runbook entry added if the feature has new failure modes
- [ ] `CHANGELOG.md` updated under `[Unreleased]`
- [ ] (feature-specific) …

## 8. Risks & open questions

| ID | Risk / question | Owner | Resolve by |
|---|---|---|---|
| Q-1 | … | @owner | YYYY-MM-DD |
| R-1 | … | @owner | YYYY-MM-DD |

## 9. Dependencies

> Other specs, services, teams, or events this work depends on.

- …

## 10. References

> Tickets, docs, prior art, external links.

- Architecture: [`../../docs/architecture.md`](../../docs/architecture.md)
- Related ADRs: …
- External: …
