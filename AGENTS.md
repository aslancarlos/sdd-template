# AGENTS.md

> General-purpose instructions for any AI coding agent (Claude, Codex, Cursor, Aider, Continue, …) operating in this repository.
> Claude-specific guidance is in [`CLAUDE.md`](./CLAUDE.md); both files are intentionally similar.

## TL;DR for agents

1. **This project uses Spec-Driven Development.** Specs in `specs/`, principles in `specs/constitution.md`.
2. **No new feature code without a spec.** Propose `specs/NNN-slug/spec.md` first.
3. **Reference the spec in commit messages and PRs**: `Refs: specs/NNN-slug/`.
4. **Respect the constitution.** It encodes inviolable project rules.
5. **Update specs alongside code.** A spec that lies is worse than no spec.

## Repository map

| Path | What it is |
|---|---|
| `specs/` | The source of truth for *what* and *why*. Read before coding. |
| `docs/decisions/` | Architecture Decision Records (ADRs) — *why we chose this*. |
| `docs/architecture.md` | High-level system view. |
| `docs/runbook.md` | How to operate the system in prod. |
| `docs/glossary.md` | Domain vocabulary. |
| `CHANGELOG.md` | User-visible changes per release. |

## Required behaviors

- **Plan before patching.** Outline your approach to the human before sending a multi-file diff.
- **Small, reviewable diffs.** One concern per PR.
- **Idempotent operations.** Re-running your changes should not corrupt state.
- **Show your work.** When a decision was non-obvious, capture it in an ADR or the relevant spec.

## Forbidden behaviors

- Editing `LICENSE`, `CODE_OF_CONDUCT.md`, or `SECURITY.md` without explicit human request.
- Disabling tests, linting, or pre-commit hooks to "make things pass".
- Adding dependencies without justification in the PR body.
- Committing secrets, tokens, or `.env` files.
- Rewriting git history of shared branches.

## Verification before declaring done

```bash
make lint && make test
```

If those do not exist in your fork, run the equivalents and document them in [`CLAUDE.md`](./CLAUDE.md).
