#!/bin/bash

LOGFILE="/var/log/server_hardening.log"

echo "===== Linux Server Hardening Started =====" | tee -a $LOGFILE

# 1. Update system
yum update -y >> $LOGFILE 2>&1

# 2. Disable root SSH login
sed -i 's/^#PermitRootLogin yes/PermitRootLogin no/' /etc/ssh/sshd_config

# 3. Disable password authentication
sed -i 's/^#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config

# 4. Restart SSH
systemctl restart sshd

# 5. Enable firewall
systemctl enable firewalld
systemctl start firewalld

# 6. Allow SSH only
firewall-cmd --permanent --add-service=ssh
firewall-cmd --reload

# 7. Password policy
sed -i 's/^PASS_MAX_DAYS.*/PASS_MAX_DAYS 90/' /etc/login.defs
sed -i 's/^PASS_MIN_DAYS.*/PASS_MIN_DAYS 7/' /etc/login.defs
sed -i 's/^PASS_WARN_AGE.*/PASS_WARN_AGE 14/' /etc/login.defs

# 8. Disable unused services
systemctl disable avahi-daemon cups 2>/dev/null

# 9. Enable audit logging
systemctl enable auditd
systemctl start auditd

echo "===== Linux Server Hardening Completed =====" | tee -a $LOGFILE

