# NEXUS VPN

NEXUS VPN is a cross-platform, full-tunnel VPN client/server project for Android and Windows.

**Current status:** architecture and bootstrap specification (0.x). This is not yet a production VPN and does not include a live server or working client binaries.

## Target
- Android and Windows clients
- Full-device traffic tunnel (not only browser traffic)
- WireGuard as the first transport
- Russian-language NEXUS interface
- Zero-cost-first deployment, with honest disclosure of availability and bandwidth limits

## Free deployment reality
A free VPN server needs a machine with a reachable public endpoint. The first MVP will support a self-hosted Linux gateway (for example, the user's existing dual-boot PC when booted into Ubuntu). This costs no hosting fee, but requires the PC to stay on, router port forwarding, and a public IPv4/IPv6 route. If the ISP uses CGNAT and does not provide inbound connectivity, direct WireGuard hosting will not work without a relay or a different reachable host.

GitHub Actions is used for building and testing clients, **not** as a VPN server. CI runners are temporary and must never be treated as permanent VPN infrastructure.

## Repository layout
- `docs/` architecture, threat model, roadmap and deployment notes
- `server/` safe templates and Linux gateway bootstrap
- `clients/android/` Android client implementation target
- `clients/windows/` Windows client implementation target
- `.github/workflows/` CI bootstrap

## Security rules
- Never commit private keys, client configs containing keys, access tokens, or server credentials.
- Do not silently route traffic before the user presses Connect and approves the OS VPN permission.
- Implement a kill switch / fail-closed behavior before claiming leak protection.
- Do not claim anonymity. A VPN shifts trust from the ISP/network to the VPN operator.
- Do not bypass account, service, or regional eligibility restrictions. A VPN cannot guarantee ChatGPT availability.

## Next milestone
Implement the Linux WireGuard gateway and Android/Windows tunnel clients in small testable steps.
