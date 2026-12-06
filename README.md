# Ubuntu Security & Network Audit (`ubuntu-security-audit`)

A lightweight, read-only Bash diagnostic script for auditing Ubuntu/Debian production servers and workstations.

## What It Checks
- **Network Interfaces & ARP Neighbors:** Identifies active subnets and local LAN devices (`ip addr`, `ip neigh`).
- **Listening Sockets:** Lists TCP/UDP services bound to localhost vs. external interfaces (`ss -tulnp`).
- **Firewall Posture:** Verifies `ufw` status and default incoming/outgoing policies.
- **SSH Hardening:** Audits `/etc/ssh/sshd_config` for root login and password authentication settings.
- **Authentication Logs:** Surfaces recent failed SSH login attempts from `/var/log/auth.log`.

## Usage
Run `chmod +x audit.sh` and then `sudo ./audit.sh`.

## Safety
This script is **100% read-only** and makes zero changes to system files, firewall rules, or running services.
