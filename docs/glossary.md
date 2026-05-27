# Glossary

> Domain terms used in code, specs, and conversations. Keep entries short. Add a term the first time someone has to ask what it means.

## How entries are structured

- **Term** — one-line definition. _Example or context. See also: `link`._

## Terms

- **ADR (Architecture Decision Record)** — A dated, immutable record of a single architectural decision and its consequences. Lives in [`./decisions/`](./decisions/).
- **Spec** — A document under `specs/NNN-slug/spec.md` describing the *what* and *why* of a proposed change.
- **Plan** — Companion to a spec under `plan.md`, describing the *how*.
- **Tasks** — Atomic, ordered steps that implement a plan, listed in `tasks.md`.
- **Constitution** — The set of inviolable project principles. See [`../specs/constitution.md`](../specs/constitution.md).
- **Fail-closed** — On error, reject (do not "let it through"). Default stance for security-sensitive paths.
- **Fail-open** — On error, allow (used carefully for availability-sensitive non-security paths).
- **Golden signals** — Rate, errors, duration, saturation. The four metrics that matter most for an SLI.
- **SLI / SLO / SLA** — Indicator (measured), Objective (internal goal), Agreement (external commitment).
- **Idempotent** — Running the operation more than once has the same effect as once.
- **Source of truth** — The authoritative store for a piece of data. Other copies are caches.
- **Tracing context** — The `traceparent` / `tracestate` headers propagated across services to stitch a request's spans together.

## Project-specific terms

> Add your domain vocabulary here. Examples below — replace with real ones.

- **Short code** — A compact, URL-safe identifier (e.g., `aB3xZ9`) that maps to a long URL.
- **Resolver** — The component that looks up a short code and returns the long URL.
- **Click event** — A record emitted every time a short code is resolved, used for analytics.
