# 6R Cloud Migration Decision Matrix

| Strategy | Trigger Criteria | Azure Target Pattern | Example Workload |
| :--- | :--- | :--- | :--- |
| **Rehost (Lift & Shift)** | Urgent DC exit; minimal code change | Azure VMs (`Standard_B2als_v2` / `D-series`) + NSGs | Legacy Linux web nodes |
| **Replatform** | Modernize OS/DB runtime without full rewrite | Ubuntu 24.04 LTS + NGINX + PostgreSQL 16 (`scram-sha-256`) | `azure-two-tier-nextops` Web/DB stack |
| **Refactor** | High scaling or release velocity demand | App Service / AKS / Azure Database for PostgreSQL | Stateless Python Flask APIs |
| **Rearchitect** | Monolith bottleneck; event-driven need | Azure Functions + Service Bus + Private Endpoints | Async batch workers |
| **Retire** | Duplicate or zero-traffic service | Decommission after archival snapshot | Deprecated staging VMs |
| **Retain** | Regulatory or hardware pin | Hybrid VPN / ExpressRoute integration | On-prem compliance appliances |
