# Linux Server Hardening Project

## 📌 Overview
A Linux server hardening automation script designed to secure servers by applying industry best practices.

## 🔐 Security Measures Implemented
- Disabled root SSH login
- Enforced SSH key-based authentication
- Configured firewall rules
- Applied password aging policies
- Disabled unused services
- Enabled auditing and logging

## 🛠 Technologies
- Linux (CentOS/RHEL)
- Bash Scripting
- SSH
- firewalld
- auditd

## ▶️ How to Run
```bash
chmod +x harden.sh
sudo ./harden.sh

