#!/usr/bin/env bash
set -euo pipefail

echo "=== NEXUS VPN HOST CHECK ==="
echo "OS: $(. /etc/os-release 2>/dev/null; echo "${PRETTY_NAME:-unknown}")"
echo "Kernel: $(uname -r)"
echo "WireGuard tool: $(command -v wg >/dev/null 2>&1 && wg --version | head -n1 || echo 'not installed')"

default_iface="$(ip -4 route show default 2>/dev/null | awk 'NR==1 {for(i=1;i<=NF;i++) if($i=="dev") {print $(i+1); exit}}')"
echo "Default interface: ${default_iface:-not detected}"
if [[ -n "${default_iface}" ]]; then
  echo "Local IPv4:"
  ip -4 -o addr show dev "$default_iface" scope global | awk '{print $4}' || true
fi

echo "Default IPv4 route:"
ip -4 route show default 2>/dev/null || true

public_ip=""
if command -v curl >/dev/null 2>&1; then
  public_ip="$(curl -4 -fsS --max-time 5 https://api.ipify.org 2>/dev/null || true)"
fi
echo "Public IPv4: ${public_ip:-not available}"

if [[ -n "$default_iface" ]]; then
  local_ips="$(ip -4 -o addr show dev "$default_iface" scope global | awk '{print $4}' | cut -d/ -f1 || true)"
  if grep -Eq '^(10\.|192\.168\.|172\.(1[6-9]|2[0-9]|3[01])\.|100\.(6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7])\.)' <<< "$local_ips"; then
    echo "Inbound IPv4 hint: local interface has a private/shared address; router NAT or ISP CGNAT may be present."
  else
    echo "Inbound IPv4 hint: no common private/shared IPv4 range detected on the default interface."
  fi
fi

echo
echo "This is a read-only diagnostic. It does not open ports, change firewall rules, create keys, or start a VPN."
echo "Do not post the full output publicly; redact public/local IP addresses before sharing."
