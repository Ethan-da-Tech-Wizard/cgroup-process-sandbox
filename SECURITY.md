# Security Policy

## Supported Versions

Security fixes are applied to the `main` branch and the latest tagged release.

| Version | Supported |
| ------- | --------- |
| `main` / `1.x` | Yes |
| Older snapshots | No |

## Security Model & Scope

`cgroup-process-sandbox` is a Linux user-space resource governance and namespace isolation wrapper (`unshare` + `systemd-run` / `cgroup v2`):

- **Fail-closed namespace isolation:** By default, the wrapper refuses to execute if user, PID, or network namespace isolation cannot be established. Host-mode execution requires explicit opt-in via `ETHAN_HOST=1`.
- **Host-dependent guarantees:** Effective containment depends on the host kernel configuration, user namespace permissions, and availability of the `systemd` user bus.
- **Not a hypervisor:** This tool is designed to protect developer workstations from runaway memory/CPU usage, swap thrashing, zombie processes, and accidental process signaling. Do not rely on it alone as a security boundary against actively hostile, untrusted code where VM-level isolation is required.

## Reporting a Vulnerability

Please **do not** open a public GitHub issue for security vulnerabilities.

Instead, report vulnerabilities privately via GitHub Security Advisories on this repository (`Security` -> `Report a vulnerability`). Include:

1. A clear description of the issue and affected script(s).
2. Steps to reproduce, including Linux distribution, kernel version, and `systemd` version.
3. Expected vs. actual behavior and any suggested remediation.

Reports will be acknowledged and triaged as promptly as possible.
