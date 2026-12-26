# Windows client target

Native C#/.NET desktop application controlling the official WireGuard for Windows tunnel service / WireGuardNT. Do not implement cryptography or a custom network driver.

Initial screens:
- Home: connection state, selected server, Connect/Disconnect
- Diagnostics: short, redacted report with copy action
- Settings: start with Windows, auto-reconnect, DNS behavior

The installer must clearly disclose required privileges and must not silently change system routing.
