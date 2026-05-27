# Contributing

Thanks for considering a contribution! This project follows **Spec-Driven Development (SDD)** — please skim [`specs/README.md`](./specs/README.md) and [`specs/constitution.md`](./specs/constitution.md) before opening a non-trivial PR.

## Ways to contribute

| Kind | Where it goes |
|---|---|
| Bug report | GitHub issue using *Bug report* template |
| Feature request | GitHub issue using *Feature request* template |
| **New spec proposal** | GitHub issue using *Spec proposal* template, then PR adding `specs/NNN-slug/spec.md` |
| Documentation fix | Direct PR (no issue needed) |
| Question | GitHub Discussions (if enabled) |

## Setup

```bash
git clone https://github.com/<your-org>/<your-repo>.git
cd <your-repo>
make install
cp .env.example .env       # if present
make test                  # must pass before you start
```

## Branching

- `main` — always green, always deployable.
- `feat/<slug>` · `fix/<slug>` · `chore/<slug>` · `docs/<slug>` — short-lived working branches.
- Long-lived branches (> 1 week) are discouraged. Break work into smaller PRs.

## Commit message format

[Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<optional scope>): <imperative summary, < 72 chars>

<body — the why, not the what>

Refs: specs/NNN-slug/
BREAKING CHANGE: <only if applicable>
```

**Types**: `feat`, `fix`, `chore`, `docs`, `refactor`, `test`, `perf`, `ci`, `build`, `style`.

## The SDD flow for a non-trivial change

1. **Open a *Spec proposal* issue.** State the problem, outcome, and rough scope.
2. **Get an OK from a maintainer** (lightweight — one thumbs-up is enough on most repos).
3. **Open a PR adding `specs/NNN-slug/spec.md`** in `status: draft`. Iterate to `status: approved`.
4. **Add `plan.md` and `tasks.md`** (can be the same PR or follow-ups).
5. **Implement** in small PRs, each referencing `specs/NNN-slug/`.
6. **Update `CHANGELOG.md`** under `[Unreleased]`.
7. **Mark the spec `status: done`** when acceptance criteria are met.

For trivial changes (≤ 20 lines, no public contract change, no new behavior), skip steps 1–4 and go straight to a PR.

## Pull request checklist

- [ ] Linked to a spec (or labeled `trivial`)
- [ ] `make lint` clean
- [ ] `make test` green
- [ ] New behavior has at least one test
- [ ] `CHANGELOG.md` updated under `[Unreleased]`
- [ ] No secrets in the diff (`git diff --staged | grep -iE 'secret|token|password|api[_-]?key'`)
- [ ] Commit messages follow Conventional Commits

## Code review etiquette

- The author is not their code. Critique the patch, not the person.
- Use `nit:` for non-blocking suggestions.
- Approving is as important as requesting changes — say yes when it is yes.
- Reviewers are expected to respond within ~2 business days.

## Releasing (maintainers)

1. Move the `[Unreleased]` section in `CHANGELOG.md` to a new version heading.
2. Tag: `git tag -a vX.Y.Z -m "Release vX.Y.Z" && git push --tags`.
3. Draft a GitHub release pointing to the changelog section.
4. (Optional) Publish to your package registry.
