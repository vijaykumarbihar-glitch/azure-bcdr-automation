# Azure BCDR & High Availability — Basic to Advanced Complete Notes

> End-to-end guide from **Backup / HA / DR fundamentals** to **Azure Site Recovery (ASR), Recovery Plans, Global Routing, Ransomware Immutability, and DR Drill execution**.

---

## 🟢 Level 1: BASIC (Core Concepts Every Engineer Must Know)

### 1.1 Backup vs High Availability (HA) vs Disaster Recovery (DR)
| Concept | Protects Against | Example |
| :--- | :--- | :--- |
| **Backup** | Accidental deletion, corruption, ransomware | Azure Backup / Recovery Services Vault snapshots |
| **High Availability (HA)** | Single VM/rack/zone failure *within a region* | Availability Zones, **VMSS**, Load Balancer |
| **Disaster Recovery (DR)** | Entire **region outage** or major catastrophe | **Azure Site Recovery (ASR)**, GRS, Traffic Manager, Front Door |

### 1.2 RTO vs RPO (Simple Timeline)
```text
   Last Backup / Sync         DISASTER 💥           App Online Again
─────────●─────────────────────────┼───────────────────────●──────────
         │◄──────── RPO ──────────►│◄──────── RTO ────────►│
         (Max acceptable data loss) (Max acceptable downtime)
```
- **RPO**: *How much data can the business afford to lose?* (e.g., 15 min, 24 hrs)
- **RTO**: *How fast must the app come back online?* (e.g., 30 min, 4 hrs)
- **Rule**: Lower RTO/RPO = higher infrastructure cost. Always classify apps into **Tier 1 / Tier 2 / Tier 3** first!

---

## 🟡 Level 2: INTERMEDIATE (Redundancy, Vaults & Global Routing)

### 2.1 Azure Storage Redundancy Matrix
| Option | Copies | Scope | Best Use Case |
| :--- | :---: | :--- | :--- |
| **LRS** | 3 | Single datacenter | Dev / UAT, easily recreated data |
| **ZRS** | 3 | 3 Availability Zones (same region) | Standard Prod requiring Zone HA |
| **GRS** | 6 | 3 Primary + 3 Paired Secondary Region | Critical Prod needing DR |
| **RA-GRS** | 6 | Same as GRS + Read-only secondary | Read-heavy global continuity |
| **GZRS** | 6 | 3 Zones Primary + 3 Secondary Region | Mission-critical Tier-1 Prod |

### 2.2 Azure Backup & Recovery Services Vault Essentials
- **Instant Restore**: Keeps recent snapshots (1–5 days) locally for rapid VM recovery before tiering to vault storage.
- **Retention Tuning**: Balance compliance vs FinOps (e.g., Daily 30d, Weekly 12w, Monthly 12m — avoid infinite retention!).
- **Soft Delete & Multi-User Authorization (MUA)**: Soft delete retains deleted backup data for 14+ days; **Immutable Vault** blocks even compromised admins from wiping backups during ransomware attacks!

### 2.3 Traffic Manager vs Azure Front Door (DR Failover)
| Service | Layer | Best For | Failover Speed |
| :--- | :---: | :--- | :--- |
| **Traffic Manager** | DNS (L4) | Non-HTTP workloads, region DNS failover | Slower (depends on DNS TTL) |
| **Azure Front Door** | HTTP/HTTPS (L7) | Web/API global routing, WAF, TLS, SSL offload | **Very fast** (anycast edge health probes) |

---

## 🔴 Level 3: ADVANCED (ASR Orchestration, DR Drills & Interviews)

### 3.1 Designing an Enterprise ASR Recovery Plan
Never fail over 25 servers manually in random order! Use **Recovery Plan Groups**:
1. **Group 1 — Data & Identity Tier**: Domain Controllers / DNS / Databases come online first.
2. **Group 2 — Middleware / App Tier**: App servers start once DB health passes (pre/post Automation Runbooks).
3. **Group 3 — Web / Ingress Tier**: Front Door / Traffic Manager switches priority to secondary region.

### 3.2 Zero-Impact Test Failover (Quarterly DR Drill)
- Run **Test Failover** into an **isolated DR test VNet** (does NOT impact Production!).
- Validate app smoke tests, DB integrity, certificates, and Private DNS resolution.
- Record **Actual RTO & Actual RPO** vs SLA target — update runbooks with gaps found.
- Clean up test failover resources immediately (FinOps hygiene!).

### 3.3 Failback Checklist (When Primary Region Recovers)
1. **Re-protect** failed-over VMs (reverse replication: Secondary → Primary).
2. Confirm replication health = `Protected` & RPO sync caught up.
3. Schedule controlled maintenance window → Planned Failover back to Primary.
4. Switch Traffic Manager / Front Door back → re-enable normal Primary → Secondary replication.

### 3.4 Senior Interview Q&A
1. **Q: If a VM has `Zone-Redundant` HA, do you still need Backup?**  
   *A:* **YES!** HA synchronously replicates accidental deletions, corrupt DB drops, and ransomware too. Only Backup gives point-in-time recovery.
2. **Q: Why lower DNS TTL before a planned cutover/DR switch using Traffic Manager?**  
   *A:* Client resolvers cache DNS answers for the TTL duration; lowering TTL (e.g., to `60s`) 24 hours ahead cuts failover lag dramatically.