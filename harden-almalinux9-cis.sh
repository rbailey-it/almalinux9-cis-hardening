#!/usr/bin/env bash
set -euo pipefail

# AlmaLinux 9 CIS Level 1 Server Hardening Script
# Author: Rasheed Bailey (://github.com)

echo "[*] Configuring SSH least-privilege settings..."
cat << 'SSH' > /etc/ssh/sshd_config.d/99-cis-hardening.conf
PermitRootLogin no
AllowGroups wheel
MaxAuthTries 4
ClientAliveInterval 300
ClientAliveCountMax 0
SSH
sshd -t && systemctl reload sshd

echo "[*] Configuring default-block firewalld policy..."
systemctl enable --now firewalld
firewall-cmd --set-default-zone=block
firewall-cmd --zone=block --add-service=ssh --permanent
firewall-cmd --reload

echo "[*] Enforcing password complexity (pwquality)..."
mkdir -p /etc/security/pwquality.conf.d
cat << 'PWQ' > /etc/security/pwquality.conf.d/99-cis.conf
minlen = 14
dcredit = -1
ucredit = -1
ocredit = -1
lcredit = -1
PWQ

echo "[*] Enabling persistent auditd logging..."
systemctl enable --now auditd

echo "[+] CIS Level 1 manual hardening baseline applied successfully."
