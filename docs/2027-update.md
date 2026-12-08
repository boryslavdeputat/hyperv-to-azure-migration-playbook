# 2027 update: Hyper-V to Azure in 2027

The core kit (docs 00 to 12, checklists, runbooks) still applies, and Hyper-V to Azure remains the most native Hyper-V exit: the source hypervisor and the target platform share lineage. This update covers the 2027 tooling, the right-sizing discipline, and the AI landing zone.

## 1. Why this path, and the 2027 clock

- Azure Migrate treats Hyper-V as a first-class source: appliance-based discovery and agentless replication were built for it, which removes the guest-agent negotiation that slows other paths.
- The forcing dates are **Windows Server support timelines and host hardware end-of-life**, plus Microsoft EA renewal dates. Put all three on the program plan in `docs/00_EXECUTIVE_OVERVIEW.md` as dated milestones and plan waves backwards from the earliest.
- Azure Hybrid Benefit is the economic lever unique to this path: existing Windows Server and SQL Server licenses with Software Assurance change the target cost model materially, so the license position is a design input to `docs/11_COST_MODEL.md`, not a post-migration audit.

## 2. Azure Migrate for Hyper-V: the 2027 working pattern

`docs/06_MIGRATION_AGENTS.md` describes the agent model; for Hyper-V sources the appliance model is now the default:

- Deploy the **Azure Migrate appliance on a Hyper-V host** (or a dedicated VM) per cluster or SCVMM scope. It performs discovery and agentless replication without agents inside every guest.
- Run discovery for **at least 30 days** before assessment is treated as final. The appliance collects performance history that drives right-sizing; a one-day snapshot produces oversized targets.
- Use **Azure Migrate business case** output as the first cost draft, then reconcile it against the bands in `docs/11_COST_MODEL.md`. Where they disagree, the performance data wins.
- Clustered workloads on CSVs: the appliance sees the VMs, not the shared-disk semantics. Decide shared storage patterns explicitly (Azure Files, Azure NetApp Files, or application replatform) per workload during discovery, as flagged in `docs/02_DISCOVERY.md`.
- **Test migration is a wave gate**: a workload enters a wave only after a test migration into an isolated VNet passed validation, including application smoke tests.

## 3. AI-assisted assessment and right-sizing

- The performance-based sizing in Azure Migrate assessments is the baseline; AI assistance adds value around it, not instead of it: drafting dependency narratives from appliance and flow data for owner sign-off, extracting EA and license terms from documents, and clustering the estate into wave candidates by utilization shape.
- Add two fields to the `inventory.csv` minimum in `docs/02_DISCOVERY.md` for every VM: `licensePosition` (Hybrid Benefit eligible, license-included, unknown) and `aiRole` (training, inference, RAG, none). Both change target sizing and cost.
- Right-sizing rule: size from the 95th percentile of the 30-day history, not from allocated vCPU and RAM. Hyper-V estates are chronically over-allocated, and migrating allocation instead of usage is the most common way this path overpays.
- Owners still sign the dependency edges CSV and the disposition per VM. AI drafts are inputs to that review, never the record.

## 4. GPU and AI landing zone in Azure

Extend the CAF landing zone in `docs/03_LANDING_ZONE.md` before AI workloads land:

- Dedicated **AI subscription** under the platform management group, with its own Azure Policy set, budget, and cost alerts.
- **GPU quota is a Wave 0 request**: NC and ND family quota in the target region, with capacity lead time planned like ExpressRoute. Quota approval, not VM creation, is the long pole.
- Model endpoints (Azure OpenAI and successors) reachable **only through private endpoints**; disable public network access on the resource; log model calls (deployment, tokens, caller identity) to the central Log Analytics workspace.
- Managed identities for workload-to-model access; no API keys in application configuration. Key Vault references only where a managed identity path does not exist.
- Add `DataClass` and `AIWorkload` to the tagging minimum in docs/03 so cost and audit reports can split AI spend from general compute.
- Identity note from `docs/05_ACTIVE_DIRECTORY_DC.md` still governs: cloud DCs or Entra Domain Services decided and healthy in Wave 0, before clustered or identity-dependent workloads move.

## 5. FinOps on this path

- Model **Hybrid Benefit explicitly per workload** in `docs/11_COST_MODEL.md`; it is the single largest cost variable on this path and the easiest to get wrong in both directions.
- Azure reservations and savings plans only after 60 to 90 days of stable post-migration shapes; committing at cutover locks in pre-right-sizing waste.
- AI spend alarms are separate from compute alarms: token-based services spike without any VM signal. Budget alerts on the AI subscription at 50, 80, and 100 percent, each with a named owner.
- Tie the final program milestone to **decommission evidence**: Hyper-V hosts, clusters, and SCVMM retired and removed from support contracts, not merely VMs migrated.
