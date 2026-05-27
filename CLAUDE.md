# CLAUDE.md

> Instructions for the **Claude** AI agent (Claude Code, Anthropic API, etc.) operating in this repository. Loaded automatically by Claude Code. Keep it short, factual, and current.

## Identity

This repository follows **Spec-Driven Development (SDD)**. Specifications live in `specs/`, decisions in `docs/decisions/`, and the inviolable principles in `specs/constitution.md`.

## Stack

> Replace this section in your fork.

- **Language**: `<your-language>` (Python / TypeScript / Go / Rust / …)
- **Build tool**: `<your-build-tool>` (uv / pnpm / cargo / go / …)
- **Test runner**: `<your-test-runner>`
- **Lint / format**: `<your-linter>` / `<your-formatter>`

## Quick reference

```bash
make install        # install dependencies
make test           # run the full test suite
make lint           # lint + format check
make run            # run the app locally
make spec NAME=foo  # scaffold a new spec from templates/
```

## Conventions

- **Commits**: [Conventional Commits](https://www.conventionalcommits.org/) — `feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `test:`, `perf:`, `ci:`.
- **Branches**: `feat/<slug>`, `fix/<slug>`, `chore/<slug>`.
- **New feature**: create `specs/NNN-slug/{spec,plan,tasks}.md` **before** writing code.
- **Secrets**: never in code. Use `.env` (gitignored) locally and a secret manager in production.

## Inviolable rules (see `specs/constitution.md`)

1. **No code without a spec** for non-trivial work. Trivial = ≤ 20 lines, no public contract change.
2. **Tests are not optional** for new behavior. Add at least one assertion per requirement.
3. **No secrets in code or logs.** Use env vars; redact in telemetry.
4. **Fail loudly, not silently.** Unexpected error ⇒ surface it; never swallow.
5. **Public contracts are immutable** without a major version bump and a CHANGELOG entry.

## Where to look

| When you need to … | Read … |
|---|---|
| Understand the principles | `specs/constitution.md` |
| Understand the workflow | `specs/README.md` |
| Find an architectural decision | `docs/decisions/` |
| Find domain terms | `docs/glossary.md` |
| Operate the system | `docs/runbook.md` |
| See a worked example | `specs/001-example-url-shortener/` |

## Workflow you should follow

1. Before touching new behavior, read `specs/constitution.md` and the relevant spec.
2. If no spec exists for the work, **propose one first** (`specs/NNN-slug/spec.md`).
3. Update `spec.md` / `plan.md` / `tasks.md` whenever your understanding changes.
4. Reference the spec in every PR: `Refs: specs/NNN-slug/`.
5. Smoke-test locally before declaring a task done.
6. Add a `[Unreleased]` entry to `CHANGELOG.md` for user-visible changes.

## What *not* to do

- Do not invent file paths, library APIs, or service names — verify first.
- Do not silently broaden the scope of a spec. If the work grows, update the spec or split it.
- Do not bypass linting/tests with `--no-verify`, skipped tests, or commented-out assertions.
- Do not write multi-paragraph code comments. Names should carry intent; spec carries context.
