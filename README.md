# Hyper-V to Azure - Full Company Migration Playbook

**Languages:** [English](README.md) · [Українська](README.uk.md)

> Full company-grade migration kit by [Boryslav Deputat](https://github.com/boryslavdeputat) - Cloud / SRE / Platform.  
> Built with **KLAV (UA AI) / КЛАВ (УКР ШІ)**.  
> Sites: [Portfolio](https://boryslavdeputat.com/) · [ClawDBot](https://clawdbot.llc/) · [AI hub](https://boryslavdeputat.github.io/boryslavdeputat/)

**Sister playbook:** [Hyper-V to AWS](https://github.com/boryslavdeputat/hyperv-to-aws-migration-playbook)

**Audience:** company leadership, project managers, system administrators, DevOps/SRE, network engineers.

This repository is a **complete program kit** to move **on-premises Hyper-V infrastructure to Azure** - not a marketing one-pager. It includes role-based runbooks, Active Directory / Domain Controller strategy, hybrid networking, migration agents, cutover scripts, and cost planning tables.


## 2027 update

Azure Migrate's appliance makes Hyper-V the most native exit: 30 days of discovery data drives right-sizing, Hybrid Benefit is modeled per workload, and the CAF landing zone needs an AI subscription, GPU quota, and private model endpoints from Wave 0. Details: [docs/2027-update.md](docs/2027-update.md).

## What "full migration" means here

| In scope | Out of scope (unless extended) |
|----------|--------------------------------|
| VMs (Windows/Linux) on Hyper-V | Mainframe / proprietary appliances without cloud path |
| Active Directory / DNS / DHCP strategy | Full app rewrite (separate workstream) |
| File services path | Desktop VDI farm redesign (notes only) |
| Hybrid network (VPN/ER) | Physical badge/access control systems |
| Waves, cutover, rollback, hypercare | Legal e-discovery hold moves (coordinate Legal) |

## 60-second management summary

1. **Discover** every VM, app, dependency, license, and data class.  
2. Build a **landing zone** in Azure (accounts/subscriptions, network, identity, logging).  
3. Connect **hybrid network** (Azure ExpressRoute (preferred) or dual VPN Gateway (active-active) into hub VNet / Virtual WAN).  
4. Place **Domain Controllers / identity** correctly (never "hope AD just works").  
5. Replicate with **Azure Migrate (server migration) + Azure Site Recovery patterns where needed** using **Azure Migrate appliance and/or mobility/replication agents per Microsoft guidance for Hyper-V or VMware**.  
6. Migrate in **waves** with freeze windows, validation, and rollback.  
7. Decommission on-prem only after evidence + retention policy.

**Typical duration:** 3-18 months depending on VM count, AD complexity, and change freezes.  
**Typical dual-run:** 30-90 days of paying both on-prem and cloud.

## Repository map

```
hyperv-to-azure-migration-playbook/
├── README.md / README.uk.md          # this guide
├── docs/
│   ├── 00_EXECUTIVE_OVERVIEW.md     # for leadership
│   ├── 01_RACI_CONTACTS.md          # who does what + Azure contacts
│   ├── 02_DISCOVERY.md
│   ├── 03_LANDING_ZONE.md
│   ├── 04_NETWORK_TUNNELS.md
│   ├── 05_ACTIVE_DIRECTORY_DC.md    # critical
│   ├── 06_MIGRATION_AGENTS.md
│   ├── 07_SYSADMIN_RUNBOOK.md
│   ├── 08_DEVOPS_RUNBOOK.md
│   ├── 09_NETWORK_ENGINEER_RUNBOOK.md
│   ├── 10_CUTOVER_AND_ROLLBACK.md
│   ├── 11_COST_MODEL.md
│   └── 12_SECURITY_COMPLIANCE.md
├── scripts/                         # inventory, waves, validation, cost sketch
├── templates/                       # emails, RACI, CAB, wave plans
├── checklists/
├── examples/
└── llms.txt
```

## Role-based quick links

| Role | Start here |
|------|------------|
| Executive / PMO | [docs/00_EXECUTIVE_OVERVIEW.md](docs/00_EXECUTIVE_OVERVIEW.md), [docs/11_COST_MODEL.md](docs/11_COST_MODEL.md) |
| Sysadmin | [docs/07_SYSADMIN_RUNBOOK.md](docs/07_SYSADMIN_RUNBOOK.md), [docs/05_ACTIVE_DIRECTORY_DC.md](docs/05_ACTIVE_DIRECTORY_DC.md) |
| DevOps / SRE / Platform | [docs/08_DEVOPS_RUNBOOK.md](docs/08_DEVOPS_RUNBOOK.md), [docs/03_LANDING_ZONE.md](docs/03_LANDING_ZONE.md) |
| Network engineer | [docs/04_NETWORK_TUNNELS.md](docs/04_NETWORK_TUNNELS.md), [docs/09_NETWORK_ENGINEER_RUNBOOK.md](docs/09_NETWORK_ENGINEER_RUNBOOK.md) |
| Security / Compliance | [docs/12_SECURITY_COMPLIANCE.md](docs/12_SECURITY_COMPLIANCE.md) |
| Who to call at Azure | [docs/01_RACI_CONTACTS.md](docs/01_RACI_CONTACTS.md) |

## Scripts (company-ready starters)

```bash
# Inventory (run on management host with rights to Hyper-V)
pwsh scripts/Export-HyperVInventory.ps1 -OutputPath ./out/inventory.csv

# Wave planning by heat score
python3 scripts/wave_planner.py --inventory ./out/inventory.csv --wave-size 15 --out ./out/waves.csv

# Rough cost sketch (illustrative)
python3 scripts/cost_sketch.py --inventory ./out/inventory.csv --cloud azure

# Post-cutover TCP/HTTP validation
python3 scripts/validate_cutover.py --plan examples/validation-plan.sample.json
```

## Program phases (detail in docs/)

| Phase | Goal | Exit criteria |
|-------|------|---------------|
| 0 Foundation | Landing zone, support plan, team | Accounts live, logging on, RACI signed |
| 1 Connect | Hybrid network + DNS | Redundant tunnels up, latency OK |
| 2 Identity | AD/DC design implemented | Auth works from cloud + on-prem during dual-run |
| 3 Pilot | 5-15 non-prod VMs E2E | Measured RTO, rollback drill done |
| 4 Waves | Business apps by dependency | Each wave signed GO/NO-GO |
| 5 Exit | Decommission Hyper-V | Wipe evidence, contracts, CMDB updated |


### Hyper-V specific risks

- Generation 1 vs Generation 2 (UEFI/Secure Boot) mapping to cloud boot mode
- Differencing disk chains - merge before final replication
- Dynamic VHDX - compact/convert where tooling requires
- Integration Services versions
- Replica is **not** a cloud migration tool - use MGN / Azure Migrate


## Related portfolio

- Author profile: https://github.com/boryslavdeputat  
- AI context: https://boryslavdeputat.github.io/boryslavdeputat/llms.txt  
- Domain llms.txt: https://boryslavdeputat.com/llms.txt · https://clawdbot.llc/llms.txt  

## Disclaimer

Educational and operational reference. Validate against your compliance, contracts, and SLOs. Cost figures are **illustrative** - replace with AWS Pricing Calculator / Azure Pricing Calculator and your Enterprise Discount Program (EDP) / Microsoft Enterprise Agreement rates.

## Author

**Boryslav Deputat** - Austin, TX · info@boryslavdeputat.com · https://boryslavdeputat.com/

## License

MIT - see [LICENSE](LICENSE).
