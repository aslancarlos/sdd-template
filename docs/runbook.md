# Runbook

> What to do when things go wrong. Each entry is a **symptom → diagnosis → action** triple.
> If you find yourself doing something not in this file, *add it before you forget*.

## Conventions

- `$` runs locally. `λ` runs in the production environment.
- Logs are JSON-line on stdout unless noted.
- All commands should be safe to run; destructive ones are marked **DESTRUCTIVE**.

## Inventory (fill in for your project)

| Item | Value |
|---|---|
| Production URL | `<https://app.example.com>` |
| Status page | `<https://status.example.com>` |
| Logs | `<link to logs aggregator>` |
| Metrics | `<link to dashboard>` |
| On-call rotation | `<link to schedule>` |
| Pager channel | `<chat/SMS>` |

---

## On-call cheat sheet

```bash
# health
$ curl -fsS https://app.example.com/healthz

# tail logs (replace with your tool)
$ <logs-cli> tail --service api --since 5m

# recent deploys
$ <deploy-tool> deploys --service api --limit 5

# rollback to previous release
$ <deploy-tool> rollback --service api      # DESTRUCTIVE if forward-only migrations
```

---

## Symptoms

### S-001 — All requests return 5xx

**Diagnosis**

```bash
$ curl -fsS https://app.example.com/healthz
$ <logs-cli> tail --service api --level error --since 10m
$ <metrics-cli> error_rate{service="api"}[5m]
```

**Likely causes**

- Dependency outage (DB, queue, IdP).
- Bad deploy in the last hour.
- Resource exhaustion (memory, file descriptors).

**Actions**

1. If a deploy happened in the last hour, **rollback first**, debug second.
2. If dependency: check upstream status page; degrade gracefully if a fallback exists.
3. If resource: scale out / restart pods.

---

### S-002 — Elevated latency, no error spike

**Diagnosis**

```bash
$ <metrics-cli> p95_latency{service="api"}[15m]
$ <metrics-cli> db_query_time{service="api"}[15m]
$ <metrics-cli> cache_hit_ratio{service="api"}[15m]
```

**Likely causes**

- Cache cold or evicting.
- A slow query (recent schema or index change).
- Upstream slowness (timeouts firing).

**Actions**

1. Check cache hit ratio. If low, investigate eviction policy or warmup.
2. Identify the slowest endpoint and trace one request end-to-end.
3. If a query is the culprit, capture `EXPLAIN` and open a spec for an index.

---

### S-003 — Stale data shown to users

**Diagnosis**

- Confirm read path: cache vs. datastore.
- Check replication lag (if applicable).

**Actions**

1. Force read from primary on the affected endpoint to confirm.
2. If cache: invalidate the affected keys.
3. If replication: pause cutover until lag drains.

---

## Maintenance procedures

### Deploy a new version

1. Merge PR to `main`. CI runs lint + tests.
2. Tag a release: `git tag -a vX.Y.Z -m "..."`.
3. CD picks up the tag and deploys to staging.
4. Smoke-test staging.
5. Promote to production via canary (5% → 25% → 100%) watching error rate and p95.

### Rotate a secret

1. Generate new secret value in the secret manager.
2. Add as new version; keep old version active.
3. Deploy; confirm app reads the new version.
4. Revoke old version after 24h overlap.

### Database migration

1. Migration must be **backward-compatible** (additive).
2. Deploy migration in its own PR; verify in staging.
3. Deploy app changes that use the new schema.
4. After full rollout, deploy the cleanup migration (drop old columns, etc.).

---

## Escalation

| Severity | Definition | Action |
|---|---|---|
| SEV1 | User-facing outage, no workaround | Page primary; war-room within 15 min |
| SEV2 | Degraded performance affecting most users | Page primary during business hours |
| SEV3 | Affects a subset; workaround exists | Create issue; address within 24h |
| SEV4 | Cosmetic, no impact | Backlog |

---

## Post-incident

After every SEV1/SEV2:

1. File an incident report within 48h (template in `docs/decisions/` if you keep them as ADRs).
2. Blameless. Focus on systemic factors, not individuals.
3. Track action items as issues with the `post-incident` label.
