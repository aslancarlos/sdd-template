# Onboarding

> Day-1 guide for new contributors. Goal: from `git clone` to a green merged PR in under a week.

## Day 1 — get the code running

1. **Read these, in order** (each ~5 minutes):
   - [`../README.md`](../README.md)
   - [`../CONTRIBUTING.md`](../CONTRIBUTING.md)
   - [`../specs/README.md`](../specs/README.md)
   - [`../specs/constitution.md`](../specs/constitution.md)

2. **Clone and install**

   ```bash
   git clone https://github.com/<your-org>/<your-repo>.git
   cd <your-repo>
   cp .env.example .env       # if present
   make install
   make test                  # must pass
   ```

3. **Run the app locally**

   ```bash
   make run
   ```

4. **Make a trivial PR** to verify your environment: fix a typo in a doc, add a glossary entry, tighten a comment. This proves you can lint, test, commit, push, and open a PR.

## Day 2–3 — understand the architecture

1. Read [`./architecture.md`](./architecture.md).
2. Read the **last 3 ADRs** in [`./decisions/`](./decisions/). They tell you *why* the system looks the way it does.
3. Skim [`./runbook.md`](./runbook.md) so you know where to look when something breaks.
4. Pair with someone on call (1 hour, observer mode).

## Day 4–5 — pick up a real task

1. Filter open issues by the `good-first-issue` label.
2. **Or** propose a spec for something you want to build (use the *Spec proposal* issue template).
3. Follow the SDD flow described in [`../specs/README.md`](../specs/README.md).

## Conventions checklist

- [ ] Commits follow [Conventional Commits](https://www.conventionalcommits.org/).
- [ ] PRs reference a spec (or are labeled `trivial`).
- [ ] `make lint && make test` runs locally before pushing.
- [ ] Secrets never leave your machine; `.env` stays gitignored.

## Tools you will want

- A terminal multiplexer (tmux, zellij, screen).
- An editor with EditorConfig support (most modern editors).
- `gh` CLI — makes PR review and triage much faster.
- A markdown previewer — useful when authoring specs.

## Who to ask

| Topic | Where |
|---|---|
| Build / CI | `#dev-build` |
| Architecture | `#architecture` or an ADR PR |
| Security | `security@your-domain.example` |
| General | GitHub Discussions |
