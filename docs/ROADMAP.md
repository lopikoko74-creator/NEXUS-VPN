# NEXUS VPN Roadmap

Progress is measured against the full product scope, not merely code written.

| Stage | Scope | Status |
|---|---|---|
| 0 | Requirements and architecture | In progress |
| 1 | Linux WireGuard gateway bootstrap + validation | Planned |
| 2 | Android MVP: consent, connect/disconnect, status | Planned |
| 3 | Windows MVP: connect/disconnect, status | Planned |
| 4 | Full-tunnel DNS/IPv4/IPv6 verification | Planned |
| 5 | Reconnect, diagnostics, kill switch | Planned |
| 6 | Signed installers, release pipeline, documentation | Planned |

## Release gates
No release may be called stable until route, DNS, IPv6-leak, reconnect, sleep/resume and key-handling tests pass on real devices.

## Current blockers
- The free gateway location is not yet validated. The no-cost MVP assumes a self-hosted Ubuntu PC with reachable inbound networking.
- The user's router/ISP CGNAT and port-forwarding capability must be checked before promising remote connectivity.
