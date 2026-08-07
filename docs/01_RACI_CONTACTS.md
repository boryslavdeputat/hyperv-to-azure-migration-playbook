# 01 - RACI and Azure contacts

## RACI (simplified)

| Activity | Exec sponsor | PMO | Sysadmin | Network | DevOps | Security | App owner |
|----------|--------------|-----|----------|---------|--------|----------|-----------|
| Budget / vendor | A | C | I | I | I | C | I |
| Inventory | I | A | R | C | C | C | C |
| Landing zone | I | A | C | C | R | C | I |
| Tunnels / DX-ER | I | A | C | R | C | C | I |
| AD / DC design | I | A | R | C | C | A/C | C |
| Agent install | I | C | R | I | C | C | C |
| Wave cutover | A | A | R | C | R | C | A |
| Decommission | A | A | R | C | C | C | C |

R = Responsible, A = Accountable, C = Consulted, I = Informed


### Who to contact on the Azure side

| Need | Who / where | How |
|------|-------------|-----|
| Subscription / billing | Microsoft Account Team or **Azure Portal Support** | https://portal.azure.com -> Help + support |
| Architecture | **Microsoft FastTrack for Azure** / Cloud Solution Architect | Request via AM or Partner |
| ExpressRoute | ER partner + Azure Networking | Circuit + private peering |
| Azure Migrate issues | Azure Support (Standard/Professional Direct/Unified) | Support request: Azure Migrate |
| Hybrid Benefit / licensing | Microsoft Licensing Specialist / EA portal | Validate SA / AHB eligibility **before** TCO sign-off |
| Partner delivery | Microsoft partner (SI) with Azure Expert MSP if needed | Partner Center referrals |

**Practical tip for management:** enable a paid support plan before production waves; confirm **Azure Hybrid Benefit** paperwork early - it often dominates Windows TCO.


## Internal escalation tree (fill in)

| Role | Name | Phone | Backup |
|------|------|-------|--------|
| Executive sponsor | | | |
| Migration PMO | | | |
| AD owner | | | |
| Network on-call | | | |
| Azure Account Manager | | | |
| Partner lead | | | |
