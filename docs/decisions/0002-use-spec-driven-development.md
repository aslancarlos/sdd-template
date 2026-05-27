---
id: "0002"
title: "Use Spec-Driven Development"
status: accepted
date: YYYY-MM-DD
deciders: ["@maintainers"]
---

# 0002. Use Spec-Driven Development

## Status

`accepted` · YYYY-MM-DD

## Context

We want every non-trivial change to be preceded by a written statement of *what* we are building and *why*, separate from the *how* of implementation. We also want AI coding agents to have a stable, machine-readable ground truth for the intent of the system.

Without a structured place for this, intent ends up scattered across PR descriptions, chat messages, and tickets — none of which are durable or discoverable from the repo itself.

## Decision

We adopt **Spec-Driven Development (SDD)** as the default workflow for non-trivial work in this repository.

Concretely:

- A folder under [`specs/`](../../specs/) holds the inviolable principles ([`constitution.md`](../../specs/constitution.md)), templates, and one folder per proposed or implemented feature (`NNN-slug/`).
- Each feature folder contains three files: `spec.md` (what and why), `plan.md` (how), `tasks.md` (when).
- A non-trivial change requires the spec to be approved (or at least in draft and discussed) before code is written.
- Trivial changes (≤ 20 lines, no public contract change, no new behavior) skip the spec.

## Alternatives considered

| Alternative | Why not |
|---|---|
| Ad-hoc / ticket-driven only | Intent gets lost in tickets and chat; AI agents have nothing to ground on. |
| Full RFC process with required approvals | Heavyweight; deters small but valuable improvements. |
| Pure design documents in a separate repo | Drifts from the code; review is detached from implementation. |

## Consequences

### Positive

- Reviewers have a stable artifact to push back on before code lands.
- Future contributors can read the chronology of feature intent in the repo itself.
- AI coding agents can use `specs/` as a reliable source of truth.
- Scope creep is easier to catch — if the spec did not say it, it should not be in the PR.

### Negative

- Small but real overhead for each non-trivial change.
- Specs can rot if not maintained — mitigated by requiring spec updates in the PR that changes behavior.

### Neutral

- We need to define what counts as "non-trivial". We use the rule of thumb: more than a couple of hours of work, or any change to a public contract.

## Compliance

- The PR template asks for `Refs: specs/NNN-slug/`.
- CI checks that every `specs/NNN-*/` folder has `spec.md`, `plan.md`, and `tasks.md`.
- Quarterly maintenance: maintainers archive completed specs.

## Links

- [`specs/README.md`](../../specs/README.md)
- [`specs/constitution.md`](../../specs/constitution.md)
- Inspired by [Spec Kit](https://github.com/github/spec-kit)
