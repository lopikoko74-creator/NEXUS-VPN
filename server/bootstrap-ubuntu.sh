#!/usr/bin/env bash
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Run with sudo: sudo bash server/bootstrap-ubuntu.sh" >&2
  exit 1
fi

if ! command -v apt-get >/dev/null 2>&1; then
  echo "This bootstrap supports Ubuntu/Debian apt-based systems only." >&2
  exit 2
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y wireguard-tools iproute2 iptables curl

install -d -m 0700 /etc/wireguard

sysctl_conf="/etc/sysctl.d/99-nexus-vpn-forwarding.conf"
cat > "$sysctl_conf" <<'EOF'
net.ipv4.ip_forward=1
EOF
sysctl --system

echo
echo "Packages installed and IPv4 forwarding enabled."
echo "No keys, tunnel config, NAT rules, firewall openings, or services were created."
echo "Next: inspect interfaces and network topology, then follow server/README.md."
