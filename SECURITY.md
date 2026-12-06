# Security Policy

## Supported Versions

Only the latest published release on GitHub Releases receives updates and security patches:

| Version | Supported |
| :--- | :--- |
| `v1.0.6` (Latest) | Yes |
| `< v1.0.6` | No (upgrade via **Settings → System Software Update** or download the latest ISO) |

## Verifying Your Download

Always verify the **SHA-256** checksum of downloaded ISO images against the digest listed on the [Latest Release](https://github.com/stormwiwormPI/OpenOrbis-OS/releases/latest) page:

- **Windows (PowerShell):**
  ```powershell
  Get-FileHash .\OpenOrbis-OS-x86_64.iso -Algorithm SHA256
  ```
- **Linux / macOS:**
  ```bash
  sha256sum OpenOrbis-OS-x86_64.iso
  ```

## Reporting a Vulnerability or Concern

If you discover a security issue, privilege escalation bug, or licensing concern, please report it privately or open an issue at:
- https://github.com/stormwiwormPI/OpenOrbis-OS/issues
