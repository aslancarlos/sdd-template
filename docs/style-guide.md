# Style guide

> How we write code, prose, and commits. These are conventions, not religion — break them when you have a clear reason.

## Prose (specs, ADRs, docs)

- **Active voice.** "The worker retries the job" beats "the job is retried by the worker".
- **Present tense.** Describe the system as it *is* after the change merges.
- **Short paragraphs.** If you need a paragraph break, take it.
- **Define terms once.** Add new domain terms to [`./glossary.md`](./glossary.md), not inline definitions.
- **Lists over prose** for enumerable things (requirements, options, steps).
- **Tables over prose** for comparisons.
- **No marketing language.** Words like "robust", "scalable", "blazing fast" mean nothing without numbers.

## Naming

- **Files and folders**: `kebab-case` for docs and configs (`onboarding.md`), language-idiomatic for code (`snake_case.py`, `PascalCase.ts`).
- **Spec folders**: `NNN-slug` where `NNN` is a zero-padded sequential number and `slug` is short kebab-case.
- **Branches**: `<type>/<short-slug>` — `feat/short-code-cache`, `fix/race-on-insert`.

## Commit messages

[Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <imperative summary, under 72 chars>

<body — explain the why, the trade-offs, the risk>

Refs: specs/NNN-slug/
BREAKING CHANGE: <only when applicable>
```

**Types**: `feat`, `fix`, `chore`, `docs`, `refactor`, `test`, `perf`, `ci`, `build`, `style`.

**Bad**: `update code` · `fix bug` · `wip`
**Good**: `fix(resolver): treat 410 as cache hit to avoid stampede`

## Code

> Stack-specific conventions belong in a separate file or your linter config. The points below apply across languages.

- **Names carry intent.** A good name removes the need for a comment.
- **No abbreviations** in public APIs (`request_count`, not `req_cnt`).
- **Functions do one thing.** If you need "and" to describe one, split it.
- **No dead code.** Delete commented-out blocks; git remembers.
- **Comments answer "why", never "what".** If "what" is unclear, rename or simplify.
- **Error messages are sentences.** `Database connection refused after 3 retries.` not `db conn fail`.
- **Public contracts are documented.** Every public function / endpoint has a short description and at least one example.

## Tests

- Test names describe behavior: `returns_503_when_db_unavailable`, not `test_db_1`.
- One assertion per behavior. If you need three, write three tests.
- Arrange / Act / Assert sections separated by a blank line.
- No shared mutable state between tests.
- Integration tests over heavily-mocked unit tests where possible.

## Markdown

- ATX headings (`#`), not setext.
- Reference-style links for repeated URLs.
- Tables for tabular data, fenced code blocks for code.
- No bare URLs — wrap in `<...>` or `[label](url)`.
- One sentence per line in long-form prose (helps diffs).

## Anti-patterns we avoid

- **"Just in case" abstractions.** Add an interface when you have two implementations, not one.
- **Premature optimization.** Measure first, then optimize.
- **God objects / files.** When a file passes ~500 lines, ask whether it should split.
- **Catching `Exception` / `Throwable` / `error`.** Catch the specific type or do not catch.
- **Sleeping in tests.** Use deterministic synchronization (events, futures, fakes).
