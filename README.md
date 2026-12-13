# Azure Cloud Migration Blueprint

[![Azure CAF](https://img.shields.io/badge/Azure-Cloud_Adoption_Framework-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/)
[![PostgreSQL 16](https://img.shields.io/badge/PostgreSQL_16-scram--sha--256-336791?style=for-the-badge&logo=postgresql&logoColor=white)](#migration-lifecycle)
[![Zero Downtime](https://img.shields.io/badge/Cutover-Wave_Planned_%26_Validated-10B981?style=for-the-badge)](#repository-structure)
[![License: MIT](https://img.shields.io/badge/License-MIT-00D2FF?style=for-the-badge)](LICENSE)

Structured, production-tested **Azure Cloud Migration & Cutover Framework** providing a 6R workload decision matrix, wave-based dependency planning, pre/during/post-migration checklists, zero-surprise cutover runbooks, and automated bash/PowerShell validation scripts for multi-tier web and PostgreSQL workloads.

---

## Migration Lifecycle

```mermaid
flowchart LR
    Assess["1. Discovery & 6R Assessment"] --> Wave0["2. Wave 0: Landing Zone & CIDR (10.0.0.0/16)"]
    Wave0 --> Wave1["3. Wave 1: Non-Prod Replatform (Web + App)"]
    Wave1 --> Wave2["4. Wave 2: DB Sync (PostgreSQL 16 + scram-sha-256)"]
    Wave2 --> Cutover["5. T-0 Cutover & DNS/PIP Flip"]
    Cutover --> Verify["6. Smoke Tests & Hypercare"]
    Verify -->|"SLA Breach"| Rollback["Controlled Rollback"]
```

---

## Repository Structure

```text
azure-cloud-migration-blueprint/
├── docs/
│   ├── decision-matrix.md                # 6R migration strategy & workload scoring
│   └── wave-planning.md                  # Wave 0-3 schedule & dependency gates
├── checklists/
│   └── pre-during-post-migration.md      # Operational readiness & sign-off checklists
├── runbooks/
│   └── cutover-runbook.md                # Step-by-step T-7d to T+24h cutover & rollback
├── scripts/
│   ├── validate-migration.sh             # Bash HTTP, NGINX, and PostgreSQL validator
│   └── Verify-CutoverHealth.ps1          # PowerShell endpoint & TCP port verification
├── .gitignore
├── LICENSE
└── README.md
```

---

## Quick Start

```bash
# 1. Verify target web & database tier connectivity from bastion/web VM
chmod +x scripts/validate-migration.sh
./scripts/validate-migration.sh --web-url http://localhost --db-host 10.0.2.4 --db-port 5432

# 2. Run PowerShell cutover health verification from Windows Ops workstation
./scripts/Verify-CutoverHealth.ps1 -WebHost "10.0.1.4" -DbHost "10.0.2.4"
```

---

## Author

**Ankit Kumar** — Senior DevSecOps Engineer & Cloud Solutions Architect  
GitHub: [@it-ankit](https://github.com/it-ankit) | LinkedIn: [in/it-ankit](https://www.linkedin.com/in/it-ankit) | Email: `it.ankit05@gmail.com`
