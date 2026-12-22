# DR Failover & Failback Checklist (ASR / Traffic Manager / Front Door)

## Pre-Failover
- [ ] Confirm severity & trigger DR declaration with Incident Commander
- [ ] Verify Recovery Point freshness (RPO check) in Recovery Services Vault / ASR
- [ ] Validate secondary Hub/Spoke VNet, NSGs, UDRs, and Private DNS resolution

## Failover Execution
- [ ] Trigger ASR failover plan for Tier-1 / Tier-2 VMs
- [ ] Update Traffic Manager / Azure Front Door backend priority to secondary region
- [ ] Verify application smoke tests, database connectivity, and authentication

## Post-Failover & Failback
- [ ] Monitor health metrics & alerts in Azure Monitor / Grafana
- [ ] Document actual RTO & RPO achieved for audit & retrospective
- [ ] Re-protect workloads and schedule controlled failback window