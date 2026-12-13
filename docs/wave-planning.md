# Migration Wave Planning

| Wave | Scope | CIDR / Subnet Target | Exit Gate |
| :--- | :--- | :--- | :--- |
| **Wave 0 — Foundation** | RG, VNet (`10.0.0.0/16`), Subnets, NSGs, Key Vault, Log Analytics | `10.0.1.0/24` (Web), `10.0.2.0/24` (App/DB) | `terraform plan` clean + NSG deny rules verified |
| **Wave 1 — Dev/UAT Replatform** | NGINX reverse proxy (`127.0.0.1:5000`), Flask dashboard, Redis standby | `10.10.0.0/16` / `10.20.0.0/16` | Automated smoke test returns HTTP 200 |
| **Wave 2 — Data Tier Cutover** | PostgreSQL 16 schema (`servers`, `deployments`), `pg_hba.conf` CIDR lock | Private `10.0.2.4` / `10.0.3.4` | Row count parity + `scram-sha-256` auth confirmed |
| **Wave 3 — Prod Cutover** | DNS/Public IP switch + 48h hypercare monitoring | `10.0.0.0/16` | Zero 5xx errors and RPO/RTO SLA met |
