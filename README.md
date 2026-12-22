# Azure BCDR & High Availability Automation

![Azure Backup](https://img.shields.io/badge/Azure_Backup-ASR-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-Recovery_Vault-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE?style=for-the-badge&logo=powershell&logoColor=white)

Reference templates & runbooks for **Azure Backup, Disaster Recovery & High Availability**: **Recovery Services Vault**, **VM Backup Policy**, **ASR / Traffic Manager / Front Door** failover checklist, and **PowerShell** backup health audit script.

## RTO / RPO Tiering Matrix

| Tier | Redundancy | Compute HA | Regions | RTO | RPO |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Tier 1 (Critical)** | GRS / GZRS | VMSS (Multi-AZ) | Primary + Secondary | <= 1 hr | <= 15 min |
| **Tier 2 (Standard Prod)** | ZRS | VMSS / Multi-VM | Primary + Warm DR | 1-4 hrs | 15-60 min |
| **Tier 3 (Dev / UAT)** | LRS | Single VM | Primary | 8-24 hrs | Daily |

> Maintained by **Vijay Kumar** — DevSecOps Engineer & Azure Cloud Architect | [LinkedIn](https://www.linkedin.com/in/vijay-kumar-hwl)