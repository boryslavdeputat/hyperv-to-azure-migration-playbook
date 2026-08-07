# 06 - Migration tooling and agents

## Service

**Azure Migrate (server migration) + Azure Site Recovery patterns where needed**

## Agent / appliance

Azure Migrate appliance and/or mobility/replication agents per Microsoft guidance for Hyper-V or VMware


### Azure Migrate discovery and replication (outline)

1. Create **Azure Migrate project** in target subscription/region.
2. Deploy **Azure Migrate appliance** (Hyper-V or VMware path per Microsoft docs) with account that can read hosts/vCenter.
3. Complete discovery - VMs appear with dependency insights where enabled.
4. Create **migration wave** groups; size recommendations; set target VNet/subnet, availability settings, disk types.
5. Enable **replication** for pilot VMs; wait for initial sync + delta.
6. Perform **Test migration** into isolated subnet (non-routable to prod).
7. Production **Migrate** during freeze window; validate; stop replication when stable.

For VMware: appliance talks to vCenter; ensure DNS/NTP and sufficient snapshot/change-rate headroom on datastores.
For Hyper-V: host/cluster credentials and WinRM/CredSSP as required by current appliance version.


## Common agent prerequisites

- Outbound HTTPS to Azure endpoints (proxy exceptions as needed)  
- Correct time on source VMs  
- Free disk for snapshots/change tracking  
- Anti-virus exclusions per vendor guidance  
- Local admin for install  
- No blocked UEFI Secure Boot issues for Gen2/Gen2 VMs  

## What NOT to use as primary migration

- Manual export/import for hundreds of VMs (too slow, error-prone)  
- Hyper-V native replica alone  
- Cold copy without cutover plan  
