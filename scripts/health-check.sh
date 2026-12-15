#! /bin/bash
# health-check.sh - quick server health report

echo "===== Server Health Check ====="
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Uptime: $(uptime)"
echo

echo "----- Disk Usage -----"
df -h

echo "----- Memory Usage -----"
free -h

echo "----- Top 5 memory process -----"
ps -aux --sort=-%mem | head -6

