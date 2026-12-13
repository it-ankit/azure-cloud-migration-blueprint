# Production Cutover & Rollback Runbook

## Cutover Sequence
1. **T-24h:** Lower DNS TTL to `60s`; run pre-flight validation on target Azure Landing Zone.
2. **T-30m:** Enable maintenance banner on legacy ingress; stop write workers.
3. **T-15m:** Execute final PostgreSQL sync and verify table row counts (`servers`, `deployments`).
4. **T-0:** Flip DNS A-record / Public IP to `pip-web-prod` (`10.0.1.4` behind NGINX `:80/:443`).
5. **T+15m:** Execute `scripts/validate-migration.sh` and confirm live UI + DB queries succeed.

## Rollback Criteria & Steps
Trigger rollback if any P1 condition persists beyond **10 minutes**:
- HTTP 5xx rate exceeds 1% on NGINX edge.
- Database connection failure between `vm-web` and `vm-db` (`TCP 5432`).

**Rollback Action:**
1. Revert DNS A-record back to legacy IP (60s TTL propagation).
2. Re-enable write workers on source database.
3. Preserve target Azure logs in Log Analytics for post-mortem root cause analysis.
