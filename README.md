# Enterprise Linux Golden Image Hardening (AlmaLinux 9 / CIS Level 1)

## Overview
Hardened a reusable RHEL-compatible **AlmaLinux 9** server baseline template aligned with **CIS Level 1 Server Benchmarks** using **OpenSCAP** (`scap-security-guide`) and automated Bash remediation.

## Key Security Controls Implemented
- **SSH Least-Privilege Lockdown (`/etc/ssh/sshd_config.d/99-cis-hardening.conf`):** Disabled direct root login (`PermitRootLogin no`), restricted remote access to the `wheel` group (`AllowGroups wheel`), limited authentication attempts (`MaxAuthTries 4`), and enforced idle session timeouts (`ClientAliveInterval 300`, `ClientAliveCountMax 0`).
- **Default-Block Host Firewall (`firewalld`):** Set default zone to `block` to drop unsolicited inbound traffic (including Cockpit port 9090) and explicitly permitted only `ssh`.
- **Strong Password Policy (`pwquality`):** Enforced 14-character minimum password length requiring uppercase, lowercase, numeric, and special characters.
- **Persistent Kernel Auditing (`auditd`):** Enabled `auditd` at boot for continuous security event logging.
- **SELinux Enforcing:** Maintained SELinux in `enforcing` mode across kernel relabeling and system reboots.

## Repository Contents
- `harden-almalinux9-cis.sh` — Idempotent Bash script applying the CIS Level 1 manual baseline controls.
- `reports/final-audit.html` — OpenSCAP XCCDF compliance evaluation report (`cis_server_l1` profile).
