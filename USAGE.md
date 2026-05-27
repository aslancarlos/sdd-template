# Using `sdd-template`

> Detailed guide for adopting this template in your project. For a quick overview, see [`README.md`](./README.md).

## Table of contents

- [Mental model](#mental-model)
- [Bootstrapping a new project](#bootstrapping-a-new-project)
- [Adopting it in an existing project](#adopting-it-in-an-existing-project)
- [Adapting to your stack](#adapting-to-your-stack)
  - [Python](#python)
  - [Node / TypeScript](#node--typescript)
  - [Go](#go)
  - [Rust](#rust)
- [Day-to-day with SDD](#day-to-day-with-sdd)
- [Working with AI agents](#working-with-ai-agents)
- [FAQ](#faq)

---

## Mental model

This template gives you three things at once:

1. **A complete documentation skeleton** — README, contributing, security, code of conduct, changelog, ADRs, glossary, runbook, onboarding, style guide.
2. **GitHub plumbing** — issue forms, PR template, code owners, dependabot, CI starter.
3. **A working Spec-Driven Development setup** — constitution, templates, and a fully worked example feature.

You can throw away any of these. Most projects keep all three.

---

## Bootstrapping a new project

### From the GitHub UI

1. Visit <https://github.com/aslancarlos/sdd-template>.
2. Click **Use this template → Create a new repository**.
3. Choose the owner, name, and visibility.
4. Clone the new repo locally.

### From the command line

```bash
gh repo create my-project \
  --template aslancarlos/sdd-template \
  --public \
  --clone

cd my-project
```

### Without GitHub

```bash
git clone https://github.com/aslancarlos/sdd-template.git my-project
cd my-project
rm -rf .git
git init -b main
git add .
git commit -m "chore: bootstrap from sdd-template"
```

---

## Adopting it in an existing project

You can also cherry-pick the SDD parts into an existing repository:

```bash
# from inside your existing repo
curl -L https://github.com/aslancarlos/sdd-template/archive/refs/heads/main.tar.gz \
  | tar -xz --strip-components=1 \
    sdd-template-main/specs \
    sdd-template-main/docs/decisions \
    sdd-template-main/CLAUDE.md \
    sdd-template-main/AGENTS.md

git add specs docs/decisions CLAUDE.md AGENTS.md
git commit -m "chore: adopt spec-driven development"
```

Adapt `CLAUDE.md` and your existing `CONTRIBUTING.md` to reference the new `specs/` flow.

---

## Adapting to your stack

The template is language-agnostic by design. The `Makefile` has placeholder targets. Replace them with the commands your stack uses. Below are starting points.

### Python

```makefile
install:
	uv sync                                # or: pip install -e .[dev]

test:
	uv run pytest

lint:
	uv run ruff check .
	uv run ruff format --check .

format:
	uv run ruff format .

run:
	uv run python -m your_package
```

Add to `.gitignore` (already present in the template):

```
.venv/
__pycache__/
*.egg-info/
.pytest_cache/
.ruff_cache/
.mypy_cache/
```

### Node / TypeScript

```makefile
install:
	pnpm install                           # or: npm ci

test:
	pnpm test                              # or: npm test

lint:
	pnpm biome check .                     # or: pnpm eslint .

format:
	pnpm biome format --write .            # or: pnpm prettier --write .

run:
	pnpm dev
```

Add to `.gitignore` (already present):

```
node_modules/
dist/
.next/
.turbo/
```

### Go

```makefile
install:
	go mod download

test:
	go test ./...

lint:
	golangci-lint run

format:
	gofmt -w .

run:
	go run ./cmd/your-app
```

### Rust

```makefile
install:
	cargo fetch

test:
	cargo test

lint:
	cargo clippy --all-targets --all-features -- -D warnings

format:
	cargo fmt

run:
	cargo run
```

---

## Day-to-day with SDD

### Starting a new feature

```bash
# 1. Create a new spec from templates
make spec NAME=my-feature
# produces: specs/NNN-my-feature/{spec.md,plan.md,tasks.md}

# 2. Fill out spec.md first, get it reviewed
$EDITOR specs/NNN-my-feature/spec.md
git checkout -b feat/my-feature
git add specs/NNN-my-feature/spec.md
git commit -m "spec(my-feature): draft initial spec"
gh pr create --title "spec(my-feature): proposal" --body "Refs: specs/NNN-my-feature/"
```

### After the spec is approved

```bash
# 3. Write the plan and tasks (same branch or follow-up PR)
$EDITOR specs/NNN-my-feature/plan.md specs/NNN-my-feature/tasks.md
git add specs/NNN-my-feature/
git commit -m "spec(my-feature): add plan and tasks"

# 4. Implement task by task in small PRs that all reference the spec
git checkout -b feat/my-feature-t001
# ... code ...
git commit -m "feat(my-feature): implement T-001 ...

Refs: specs/NNN-my-feature/"
```

### When the spec is done

- Tick the final acceptance criterion in `spec.md`.
- Set `status: done` in the frontmatter.
- Move the changelog entry from `[Unreleased]` to the next version on release.

---

## Working with AI agents

This template is designed to make AI coding agents far more useful by giving them durable ground truth.

### Claude Code

`CLAUDE.md` is auto-loaded. Update its **Stack** section to reflect your real stack so Claude knows which commands to use.

```bash
# In a new project, open Claude Code in the repo root:
claude
# Then ask it to:
#   "Read CLAUDE.md and specs/constitution.md, then propose spec 002 for <thing>."
```

### Other agents (Codex, Cursor, Aider, Continue)

`AGENTS.md` provides general guidance. Most agents pick it up automatically if it sits at the repo root.

### Recommended prompt patterns

- **Before coding**: *"Read `specs/NNN-slug/spec.md` and `plan.md`. Implement task `T-NNN` from `tasks.md`. Reference the spec in the commit message."*
- **Before proposing**: *"Draft `specs/NNN-slug/spec.md` for the following feature, following the template in `specs/templates/spec.md` and respecting `specs/constitution.md`."*
- **Before reviewing**: *"Compare the diff against `specs/NNN-slug/spec.md`. Flag anything that exceeds the spec's scope."*

---

## FAQ

### Do I have to write a spec for every change?

No. Trivial changes (≤ 20 lines, no public contract change, no new behavior) go straight to a PR. The spec discipline is for non-trivial work.

### What if my project is too small for ADRs?

It is probably not. Even a small project benefits from `0001-record-architecture-decisions.md` plus one or two more. Three ADRs in a year is a healthy rate.

### Can I keep specs in a wiki instead?

You can, but you lose three things: they will not show up in code review, they will not version with the code, and AI agents will not see them. Keeping them in-repo costs nothing.

### What if the spec changes mid-implementation?

That is normal. Update `spec.md` and `plan.md` in the same PR that changes behavior. A spec that lies is worse than no spec.

### How do I prune old specs?

Set `status: archived` in the frontmatter. Do not delete — they are part of the project's history. Some teams move archived specs to `specs/archive/` to keep the active list short; either way works.

### The example spec uses HTTP + SQL — I'm building a library, not a service.

The example is illustrative. The structure (problem, outcome, FRs, NFRs, acceptance) applies to anything. Replace the HTTP contract section in `plan.md` with whatever your library exposes (public functions, types, error semantics).

### My project is not on GitHub.

The SDD bits (`specs/`, `docs/`, `CLAUDE.md`, `AGENTS.md`, `Makefile`) work anywhere. The `.github/` folder is GitHub-specific; ignore or delete it, and copy the equivalent into your forge's format (GitLab `.gitlab/`, Gitea, etc.).
