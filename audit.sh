#!/usr/bin/env bash
# Read-Only Ubuntu Server & Network Security Audit Script
set -euo pipefail

echo "========================================"
echo " Ubuntu Security & Network Audit"
echo " Host: $(hostname) | Date: $(date -u)"
echo "========================================"

echo -e "\n[1] Network Interfaces & Local IPs"
ip -4 -brief addr show

echo -e "\n[2] Local ARP / Neighbor Table"
ip neigh show

echo -e "\n[3] Listening Ports & Exposed Services"
if command -v ss >/dev/null 2>&1; then
    ss -tulnp 2>/dev/null || ss -tuln
else
    echo "ss not installed."
fi

echo -e "\n[4] UFW Firewall Status"
if command -v ufw >/dev/null 2>&1; then
    sudo -n ufw status verbose 2>/dev/null || echo "Run with sudo to view UFW rules."
else
    echo "UFW not installed."
fi

echo -e "\n[5] SSH Daemon Hardening Check"
if [ -f /etc/ssh/sshd_config ]; then
    grep -Ei '^(Port|PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)' /etc/ssh/sshd_config || echo "Default SSH settings in use."
else
    echo "sshd_config not found."
fi

echo -e "\n[6] Failed Login Attempts (Last 10)"
if [ -r /var/log/auth.log ]; then
    grep -i "Failed password" /var/log/auth.log | tail -n 10 || echo "No recent failed password attempts."
else
    echo "auth.log not readable without sudo."
fi

echo -e "\nAudit complete."

