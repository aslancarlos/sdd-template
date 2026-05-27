---
id: "0001"
title: "Record architecture decisions"
status: accepted
date: YYYY-MM-DD
deciders: ["@maintainers"]
---

# 0001. Record architecture decisions

## Status

`accepted` · YYYY-MM-DD

## Context

As this project grows, we accumulate decisions that shape it — technology choices, patterns we adopted, things we deliberately rejected. Without a written record, that knowledge lives only in the heads of the people who were present, and disappears as the team turns over.

We need a lightweight, version-controlled way to capture significant decisions so that future contributors (including AI agents) can understand *why* the system looks the way it does.

## Decision

We will record significant architectural decisions as **Architecture Decision Records (ADRs)** stored in [`docs/decisions/`](./), following the format described by Michael Nygard.

Each ADR captures one decision, its context, the alternatives considered, and the consequences. Once accepted, an ADR is immutable — changes are made by writing a new ADR that supersedes the old one.

## Alternatives considered

| Alternative | Why not |
|---|---|
| Wiki / Confluence | Drifts from the code; hard to review; not versioned with the repo. |
| Long-form `ARCHITECTURE.md` | Hard to diff; loses chronology; mixes all decisions together. |
| Nothing (oral tradition) | Knowledge evaporates; new contributors guess. |

## Consequences

### Positive

- New contributors can read the chronological history of decisions.
- Reviewers can challenge decisions while they are `proposed`.
- AI coding agents have explicit grounding for *why* the code is structured the way it is.
- ADRs naturally produce a paper trail for audits and post-mortems.

### Negative

- A small amount of overhead per significant decision.
- Risk of ADRs going stale if the team forgets to write follow-ups. Mitigation: review the ADR index quarterly.

### Neutral

- We need to decide what counts as "significant" — we err on the side of writing one when in doubt.

## Compliance

- The PR template asks whether the change warrants an ADR.
- Quarterly review of `docs/decisions/` by the maintainers.

## Links

- Michael Nygard, *Documenting Architecture Decisions*
- <https://adr.github.io/>
