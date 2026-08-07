# 11 - Cost model


### Illustrative monthly cost bands (illustrative, NOT a quote)

| Item | Small (50 VMs) | Mid (250 VMs) | Large (1000 VMs) |
|------|----------------|---------------|------------------|
| Compute (Dsv5/Esv5 mix) | $3.5k-8k | $18k-40k | $70k-160k |
| Managed disks | $0.7k-2k | $3k-9k | $12k-35k |
| ExpressRoute / VPN egress | $0.5k-2.5k | $2k-9k | $8k-28k |
| Azure Migrate replication window | $0.4k-1.2k | $1.5k-5k | $6k-18k |
| Azure Files / ANF | $0.3k-1.2k | $1k-5k | $4k-18k |
| Monitor / Log Analytics | $0.2k-0.9k | $1k-3.5k | $3k-12k |
| Support | Developer/Standard/ProDirect | ProDirect+ | Unified |

Apply **Azure Hybrid Benefit** and reserved instances / savings plans after steady state.
Use [Azure Pricing Calculator](https://azure.microsoft.com/pricing/calculator/).


## Rightsizing rule

After 14-30 days in cloud, rightsize using actual CPU/RAM/disk metrics - on-prem peak allocations are often 2x overprovisioned.

## Scripts

`python3 scripts/cost_sketch.py --inventory out/inventory.csv --cloud azure`
