# 02 - Discovery


### Hyper-V inventory sources

- `Get-VM`, `Get-VMHardDiskDrive`, `Get-VMNetworkAdapter` on each host
- Failover Cluster Manager / `Get-ClusterGroup` for CSV workloads
- SCVMM if used
- Script in this repo: `scripts/Export-HyperVInventory.ps1`


## Minimum fields per VM

Name, host/cluster, OS, vCPU, RAM, disks, NIC/VLAN, owner, criticality (1-5), dependencies, license, disposition (rehost/rebuild/retire), target wave.

## Dependency rules

- Never move an app server before its database **unless** dual-write/CDC is designed  
- Identity (AD/DNS) is Wave 0/1 foundation  
- Shared file servers need explicit path (FSx/Azure Files or rebuild)  

## Output artifacts

- `inventory.csv`  
- Dependency edges CSV  
- License register  
- Network CIDR map (must not overlap cloud)  
