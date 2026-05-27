# Constitution

> The inviolable principles of this project. Changing one of these requires a dedicated PR labeled `constitution:` with at least two maintainer approvals.
> Last reviewed: YYYY-MM-DD.

## Identity

> Replace this section in your fork with a one-paragraph statement of what this project *is* and *is not*. Anything that would weaken this identity is rejected on principle.

**Example**: This project provides a small, opinionated URL shortener with a clear HTTP API. It is not an analytics platform, an identity provider, or a CMS. Features that pull it toward those domains are out of scope.

## Principles

### P-001 — Specifications come first

No non-trivial code without a corresponding spec in `specs/NNN-slug/`. *Trivial* means ≤ 20 lines, no public contract change, no new behavior.

### P-002 — Fail closed by default

For security-sensitive paths (authentication, authorization, validation), errors and uncertainty result in rejection. "Let it through, we'll log it" is not a position we take.

### P-003 — Tests are not optional

Every new behavior ships with at least one test that would fail without the change. Bug fixes ship with a regression test for the specific scenario.

### P-004 — Public contracts are sacred

Breaking changes to public APIs (HTTP routes, library exports, CLI flags) require a major version bump, a `CHANGELOG.md` entry under "Changed" with the word `BREAKING`, and a migration note.

### P-005 — No secrets in code, configs, or logs

Secrets live in a secret manager. Configs reference them by name. Logs and telemetry must redact them. PRs that add a secret value are rejected; the maintainer rotates the leaked value.

### P-006 — Observable by default

Every meaningful operation emits a structured log line with a stable shape: `event`, `outcome`, `latency_ms`, plus relevant identifiers. Add metrics for anything you would want to alert on.

### P-007 — Dependencies are a liability

Every new runtime dependency requires a justification in the PR (what does it do, why not implement it ourselves in 50 lines). Transitive dependencies are reviewed at the time of addition.

### P-008 — One concern per change

Pull requests address one concern. If you find yourself writing "and" in the title, split the PR.

### P-009 — Reversibility before novelty

Default to additive, reversible changes (new column, new endpoint, new flag). When a destructive change is needed, ship it behind a flag and remove the old path in a follow-up after a soak period.

### P-010 — Humans before machines, but plan for both

Docs are written for humans, but structured so AI agents can read them. Specs, ADRs, and changelogs all sit in the repo so any agent can grep them.

## Non-objectives (permanent)

> Things this project will *never* do. Citing these here prevents drift.

- _Replace this list in your fork._
- We will not bundle analytics tracking.
- We will not implement our own identity provider.
- We will not offer a desktop GUI.

## Changing the constitution

To amend or revoke a principle:

1. Open a PR with the label `constitution:`.
2. The PR body must include: the change, the motivation, and the migration impact.
3. At least two maintainers must approve.
4. Update "Last reviewed" at the top of this file.
5. Add an ADR in [`../docs/decisions/`](../docs/decisions/) recording the change.
