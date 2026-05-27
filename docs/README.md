# Documentation

This folder holds **stable** documentation — the kind that should survive multiple feature cycles.

Feature-level documentation (the *what*, *why*, *how* of a specific change) lives in [`../specs/`](../specs/) instead.

## Map

| File | Purpose | Audience |
|---|---|---|
| [architecture.md](./architecture.md) | High-level system view, components, data flow | New contributors, architects |
| [runbook.md](./runbook.md) | Operating the system in production | On-call, SRE |
| [glossary.md](./glossary.md) | Domain vocabulary | Everyone, especially newcomers |
| [onboarding.md](./onboarding.md) | Day-1 guide for new contributors | New hires / open-source first-timers |
| [style-guide.md](./style-guide.md) | Writing and code conventions | Anyone opening a PR |
| [decisions/](./decisions/) | Architecture Decision Records (ADRs) | Anyone wondering *why we chose this* |

## When to add a new doc file vs. an ADR vs. a spec

- **New doc file in `docs/`** — durable reference material that future contributors will read repeatedly.
- **ADR in `docs/decisions/`** — a single, dated decision with context and consequences. Immutable once accepted.
- **Spec in `specs/NNN-slug/`** — proposing or describing a specific change.

When in doubt, write the ADR. They are cheap and compound in value.
