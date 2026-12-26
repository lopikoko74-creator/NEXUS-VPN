# NEXUS VPN Architecture

## 1. Product scope
NEXUS VPN routes all device traffic through a user-selected VPN tunnel on Android and Windows. The first milestone is a single self-hosted exit node. Multi-region routing, accounts, subscriptions and a public relay network are explicitly out of scope for the MVP.

## 2. Components
- **Android app:** Kotlin + Android `VpnService`; WireGuard userspace tunnel integration. The app owns consent, tunnel lifecycle, status and diagnostics.
- **Windows app:** C#/.NET desktop UI; WireGuardNT / official WireGuard tunnel service integration. The app must not implement cryptography itself.
- **Gateway:** Ubuntu/Debian Linux with WireGuard, IP forwarding, NAT and firewall rules.
- **Build:** GitHub Actions for reproducible builds, unit tests and release artifacts. CI is not a hosting platform.

## 3. Routing
- Android: `0.0.0.0/0` and `::/0` only when IPv6 forwarding is correctly configured. Until IPv6 is supported end-to-end, block IPv6 inside the tunnel or explicitly prevent IPv6 leaks.
- Windows: full-tunnel default routes with DNS assigned by the tunnel profile; use official WireGuard tunnel service.
- DNS: use a resolver reachable through the tunnel. Verify DNS, IPv4 and IPv6 egress before calling the product leak-protected.
- Kill switch: later milestone; until implemented, UI must disclose that disconnect can return traffic to the normal network.

## 4. Free-first server topology
MVP topology: Android/Windows client -> encrypted WireGuard tunnel -> user's Ubuntu PC -> internet.

Requirements:
1. PC is powered on and connected.
2. Router forwards the WireGuard UDP port to the PC, or IPv6 is correctly firewalled and reachable.
3. ISP provides a public reachable address. CGNAT blocks ordinary inbound IPv4 port forwarding.
4. Dynamic DNS may be used if the public IP changes.
5. The home uplink upload speed limits client download speed; the PC and home connection become the VPN operator.

Fallbacks are documented alternatives, not assumed free capacity: a free-tier VM may have quotas, region restrictions, card verification, idle suspension, or no guaranteed availability. Do not promise unlimited bandwidth or uptime.

## 5. Privacy
- No traffic content logging.
- Minimal local diagnostics: connection state, handshake age, byte counters and error codes.
- Diagnostics must redact private/public keys, endpoint credentials, DNS query contents and user identifiers.
- No analytics or telemetry by default.
- Configuration export must warn that WireGuard client profiles contain private keys.

## 6. Threat model
Protects traffic from passive observers on untrusted local networks between client and gateway. Does not protect against malware on the endpoint, compromised VPN gateway, account tracking, browser fingerprinting, or websites identifying a logged-in user. The gateway can observe destination metadata and unencrypted traffic.

## 7. Definition of done for MVP
- Android and Windows connect/disconnect reliably.
- Full IPv4 tunnel verified using route and external-IP checks.
- IPv6 either tunneled correctly or blocked without leaks.
- DNS requests use the tunnel.
- Reconnect behavior tested after Wi-Fi/mobile network changes and sleep/resume.
- No secrets in repository or CI logs.
- Installation and server setup documented and reproducible.
