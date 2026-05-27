# Specs — Spec-Driven Development

> This folder is the source of truth for *what* the project does and *why*. If a fact about behavior is not here, the spec is wrong.

## Structure

```
specs/
├── README.md                 you are here
├── constitution.md           inviolable principles
├── templates/
│   ├── spec.md               blank template — what & why
│   ├── plan.md               blank template — how
│   └── tasks.md              blank template — when
└── NNN-slug/                 one folder per feature, ever
    ├── spec.md
    ├── plan.md
    └── tasks.md
```

## The three artifacts

| File | Question it answers | Mood |
|---|---|---|
| `spec.md` | **What** are we building? **Why**? Who benefits? When are we done? | Problem-focused. Avoid implementation detail. |
| `plan.md` | **How** are we going to build it? What did we consider? | Solution-focused. Document trade-offs. |
| `tasks.md` | **When** are we doing each piece? In what order? | Execution-focused. Atomic, checkable items. |

Spec without a plan is wishful thinking. Plan without a spec is yak-shaving.
Tasks without either is a checklist that ages badly.

## Conventions

- **Numbering** is sequential and immutable: `001`, `002`, … Never reuse a number, never renumber.
- **Slugs** are short kebab-case: `001-short-code-cache`, not `001-add-some-kind-of-cache-for-short-codes`.
- **Status** sits in the frontmatter and follows: `draft` → `approved` → `implementing` → `done` → `archived`. A `superseded` status is also valid.
- **Linking**: link related specs with relative paths. Link related ADRs the same way.
- **Frozen-once-approved**: significant scope changes mean opening a new spec or adding an addendum. Do not rewrite history.

## The flow

```
   ┌───────┐    ┌────────┐   ┌────────┐   ┌─────────────┐   ┌──────────┐   ┌──────┐
   │ idea  │──▶│ spec   │──▶│ plan   │──▶│ tasks       │──▶│ PRs/code │──▶│ done │
   └───────┘    └────────┘   └────────┘   └─────────────┘   └──────────┘   └──────┘
                  draft         draft        draft            implementing      ▲
                  approved   →  approved  →  approved      →                    │
                                                                       update spec
                                                                       status to done
```

### 1. Idea → Spec (`status: draft`)

A maintainer or contributor opens a *Spec proposal* issue, then a PR that adds `specs/NNN-slug/spec.md`. The spec describes the problem, the desired outcome, the requirements, what is out of scope, and the acceptance criteria.

The PR is reviewed for **intent, not implementation**. Questions to ask:

- Is the problem real? Whose pain is this?
- Is the outcome measurable?
- What is missing from the requirements?
- Is anything important *not* listed as out-of-scope?

### 2. Approved spec → Plan

Once the spec is approved, write `plan.md`. The plan covers architecture, the alternatives you considered, the trade-offs, and the rollback strategy. It can be the same PR or a follow-up.

### 3. Plan → Tasks

`tasks.md` breaks the plan into atomic units (1–4 hours each, ideally). Each task has a *Definition of Done* — a binary, observable condition.

### 4. Tasks → Code

Implement in small PRs. Each PR references the spec: `Refs: specs/NNN-slug/`. Update the task list as you go.

### 5. Acceptance → Done

When every acceptance criterion in the spec is true and every task is checked, set `status: done` in the spec frontmatter, move the changelog entry from `[Unreleased]` to the next release, and archive the spec (no need to delete — just stop touching it).

## What goes in a spec vs. an ADR vs. a doc

- **Spec** — describes a specific change. Dies (becomes `done`) once shipped.
- **ADR** — captures one decision. Immutable once accepted.
- **Doc in `docs/`** — durable reference that survives many features.

It is fine for a single feature to spawn a spec, two ADRs, and an update to `docs/architecture.md`.

## Index of specs

| # | Slug | Status | Summary |
|---|---|---|---|
| 001 | [example-url-shortener](./001-example-url-shortener/) | draft | A fully worked example to copy from |

> Keep this table updated as you add specs.
