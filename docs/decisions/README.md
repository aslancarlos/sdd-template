# Architecture Decision Records

> A lightweight log of significant architectural choices. Each ADR is a dated, immutable snapshot of one decision, its context, and its consequences.

## Why ADRs

Code answers *what*. Tests answer *does it work*. Specs answer *what are we building*.
**ADRs answer *why we chose this over that*** — the question that always bites the next engineer.

## Format

We use the format popularized by Michael Nygard. See [`./template.md`](./template.md).

Each ADR has these sections:

- **Status** — `proposed` · `accepted` · `superseded by NNNN` · `deprecated`
- **Context** — what forces are at play (technical, political, social, organizational)
- **Decision** — what we are doing
- **Consequences** — what becomes easier, harder, and what new problems we will face

## Lifecycle

- ADRs are **immutable** once `accepted`. To change one, write a new ADR that supersedes it.
- Numbered sequentially (`0001-`, `0002-`, …) — numbers are stable forever.
- Filename: `NNNN-kebab-slug.md`.

## Index

> Keep this list in sync. Newest at the top is fine; pick a convention and stick to it.

| # | Title | Status |
|---|---|---|
| 0001 | [Record architecture decisions](./0001-record-architecture-decisions.md) | accepted |
| 0002 | [Use Spec-Driven Development](./0002-use-spec-driven-development.md) | accepted |

## When to write an ADR

Write one when **you would be sad if the next person on this code did not know why**. Concretely:

- You chose between two or more genuinely viable options.
- You picked a default that someone might reasonably question.
- You set a constraint (technology, pattern, policy) that future work has to respect.
- You decided *not* to do something obvious.

You do **not** need an ADR for routine implementation choices (which library version, which loop construct, etc.).

## Further reading

- Michael Nygard, *Documenting Architecture Decisions* — <https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions>
- adr.github.io — patterns and tooling
