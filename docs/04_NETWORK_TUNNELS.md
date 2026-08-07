# 04 - Network tunnels and hybrid connectivity

## Primary design

Azure ExpressRoute (preferred) or dual VPN Gateway (active-active) into hub VNet / Virtual WAN

Secondary: VPN: IKEv2/IPsec, active-active gateway for HA


### Network tunnels (Azure)

#### Path A - VPN Gateway active-active

1. Create hub **Virtual Network** (non-overlapping CIDR with on-prem - critical).
2. Deploy **VpnGateway** SKU VpnGw2+ in active-active mode.
3. Create **Local Network Gateway** for on-prem prefixes.
4. Create **Connection** (IPsec/IKEv2); configure on-prem firewall with Azure public IPs.
5. BGP optional but preferred for scale.
6. UDRs: spokes -> hub Azure Firewall/NVA -> on-prem as needed.

#### Path B - ExpressRoute

1. Order ER circuit with partner; create ExpressRoute Gateway in hub.
2. Private peering; BGP; connect spokes via hub or vWAN.
3. Keep VPN as failover if architecture supports.

#### DNS hybrid

- Azure Private DNS zones linked to spokes.
- DNS private resolver or IaaS DNS forwarders.
- Entra Connect topology documented for hybrid identity.


## Firewall ports (typical for AD + management)

| Port | Use |
|------|-----|
| 53 TCP/UDP | DNS |
| 88 | Kerberos |
| 135, 49152-65535 | RPC (constrain if possible) |
| 389/636 | LDAP/LDAPS |
| 445 | SMB (prefer private only) |
| 3389 / 22 | RDP/SSH - **prefer bastion/SSM/Bastion, not public** |
| 443 | Agent / API egress to Azure |

## Anti-overlap rule

If on-prem `10.0.0.0/8` collides with cloud defaults, **renumber or NAT carefully** before wave 1. Overlapping CIDRs are the #1 hybrid failure mode.
