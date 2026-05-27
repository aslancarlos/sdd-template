---
spec_id: NNN
slug: short-kebab-slug
title: "Tasks — <same title as spec>"
status: draft
owner: "@your-handle"
created: YYYY-MM-DD
updated: YYYY-MM-DD
---

# Tasks NNN · <Title>

> Atomic breakdown of `plan.md`. Each task is 1–4 hours of work. If a task feels bigger, split it.
> Marking: `[ ]` pending · `[~]` in progress · `[x]` done · `[!]` blocked.

## Legend

- **Depends on**: tasks that must be `[x]` before this one starts.
- **Parallel with**: tasks that can run concurrently (no file conflicts).
- **DoD**: Definition of Done — binary, observable condition.

---

## Phase 1 — Scaffolding

### T-001 — <task title>

- [ ] **Depends on**: —
- [ ] **DoD**: …
- **Artifacts**: `path/to/file.ext`, `path/to/test.ext`

### T-002 — <task title>

- [ ] **Depends on**: T-001
- [ ] **Parallel with**: T-003
- [ ] **DoD**: …
- **Artifacts**: …

---

## Phase 2 — Core behavior

### T-003 — <task title>

- [ ] **Depends on**: T-001
- [ ] **DoD**: …
- **Artifacts**: …

### T-004 — <task title>

- [ ] **Depends on**: T-003
- [ ] **DoD**: …
- **Artifacts**: …

---

## Phase 3 — Polish

### T-005 — Observability

- [ ] **Depends on**: T-004
- [ ] **DoD**: structured logs emitted; metrics visible on dashboard.

### T-006 — Documentation

- [ ] **Depends on**: T-004
- [ ] **DoD**: `docs/runbook.md` updated; CHANGELOG entry under `[Unreleased]`.

---

## Phase 4 — Release

### T-007 — Canary

- [ ] **Depends on**: T-005, T-006
- [ ] **DoD**: deployed to 5%; metrics stable for 24h; error rate within SLO.

### T-008 — Full rollout

- [ ] **Depends on**: T-007
- [ ] **DoD**: 100% rollout; spec `status: done`.

---

## Progress

| Task | State | Notes |
|---|---|---|
| T-001 | [ ] | |
| T-002 | [ ] | |
| T-003 | [ ] | |
| T-004 | [ ] | |
| T-005 | [ ] | |
| T-006 | [ ] | |
| T-007 | [ ] | |
| T-008 | [ ] | |
