# Linux gateway

The first MVP gateway target is Ubuntu/Debian with WireGuard. `bootstrap-ubuntu.sh` installs packages and enables IPv4 forwarding. It intentionally does **not** generate keys, alter firewall/NAT rules, expose ports, or start a tunnel automatically.

Before exposing a server:
1. Confirm you control the host and router.
2. Confirm public inbound reachability; CGNAT may prevent it.
3. Choose a UDP port and interface after inspecting the actual machine.
4. Generate server/client keys locally and store them with restrictive permissions.
5. Configure firewall and NAT for the actual WAN interface.
6. Verify IPv4, IPv6 and DNS behavior from a client.

Do not paste private keys into GitHub issues or chat.
