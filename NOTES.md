# Azure BCDR & High Availability — Notes

## 1. Key Definitions
- **RTO (Recovery Time Objective)**: Maximum acceptable **downtime** after an outage.
- **RPO (Recovery Point Objective)**: Maximum acceptable **data loss** measured in time.
- **High Availability (HA)**: Fault tolerance *within* a region (Availability Zones, VMSS, Load Balancer).
- **Disaster Recovery (DR)**: Recovery *across* regions (ASR, GRS backup, Traffic Manager, Front Door).

## 2. Azure Storage Redundancy
| Option | Copies | Scope |
| :--- | :---: | :--- |
| **LRS** | 3 | Single datacenter (cheapest — Dev/UAT) |
| **ZRS** | 3 | Across 3 Availability Zones in primary region |
| **GRS** | 6 | LRS primary + LRS secondary region |
| **GZRS** | 6 | ZRS primary + LRS secondary region (highest Prod resilience) |

## 3. Backup & DR Services
- **Recovery Services Vault**: Manages Azure VM backups, soft delete, and immutability.
- **Azure Site Recovery (ASR)**: Replicates VMs continuously to secondary region for low RTO/RPO failover.
- **Traffic Manager / Front Door**: Routes global user traffic to healthy region during DR failover.

## 4. Golden Rule
Untested backups are not backups — always schedule periodic **DR failover drills** and record actual achieved **RTO & RPO**.