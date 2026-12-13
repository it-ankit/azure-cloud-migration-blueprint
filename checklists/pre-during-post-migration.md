# Pre / During / Post-Migration Checklists

## Pre-Migration Readiness
- [ ] Confirm Azure CAF naming (`rg-*`, `vnet-*`, `snet-*`, `nsg-*`, `vm-*`) and non-overlapping CIDRs (`10.0.0.0/16`).
- [ ] Verify DB tier has **no Public IP** and NSG restricts `TCP 5432` strictly to web/app subnet CIDR.
- [ ] Store DB credentials in Azure Key Vault (never hardcoded in `app.py` or `.tfvars`).
- [ ] Validate PostgreSQL `pg_hba.conf` allows only authorized subnet CIDR using `scram-sha-256`.
- [ ] Lower DNS TTL to 60 seconds 24 hours prior to cutover.

## During Cutover
- [ ] Place source application in maintenance mode to freeze writes.
- [ ] Capture final `pg_dump` / replication sync and verify checksum + row counts.
- [ ] Update NGINX upstream (`proxy_pass http://127.0.0.1:5000`) and reload without dropping connections (`nginx -t && systemctl reload nginx`).
- [ ] Run `scripts/validate-migration.sh` and confirm end-to-end DB query rendering on web frontend.

## Post-Migration & Hypercare
- [ ] Monitor Log Analytics Workspace for HTTP 5xx, CPU spikes, and denied NSG flows for 48 hours.
- [ ] Confirm nightly backups and DR restore verification pass.
- [ ] Decommission legacy source VMs only after business sign-off.
