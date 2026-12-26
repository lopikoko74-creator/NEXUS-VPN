# Android client target

Native Kotlin application using Android `VpnService` and the official WireGuard Android tunnel implementation/library. Do not implement WireGuard cryptography in app code.

Initial screens:
- Home: connection state, selected server, Connect/Disconnect
- Server details: endpoint, latency (when measurable), public exit IP
- Diagnostics: short, redacted report with copy action
- Settings: auto-reconnect and optional kill-switch integration when supported

The app must request Android VPN consent before establishing a tunnel.
