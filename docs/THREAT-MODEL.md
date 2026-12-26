# Security and Privacy Requirements

## Assets
WireGuard private keys, endpoint credentials, DNS settings, device traffic and diagnostic logs.

## Non-negotiable controls
- Generate keys locally on the device or gateway; never send private keys to a backend.
- Store Android secrets using Android Keystore where applicable; protect Windows configuration with OS ACLs and DPAPI.
- Never put private keys in source control, crash reports, screenshots or CI output.
- Validate imported profiles and reject malformed or unsafe routes.
- Display the active gateway and public exit IP when connected.
- Provide an emergency disconnect control.
- Do not describe the service as anonymous or claim that VPN use prevents tracking.
- Keep diagnostics opt-in and redact endpoint/key material.

## Known limitations
The self-hosted gateway operator can see metadata and can monitor traffic leaving the gateway. HTTPS protects most content in transit to websites, but not all metadata. If the gateway is compromised, VPN privacy is compromised.
