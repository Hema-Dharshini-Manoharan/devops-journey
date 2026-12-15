#! /bin/bash
# health-check.sh - quick server health report

echo "===== Server Health Check ====="
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Uptime: $(uptime)"
echo

echo "----- Disk Usage -----"
df -h /
echo

echo "----- Memory Usage -----"
free -h
echo

echo "----- Top 5 memory process -----"
ps aux --sort=-%mem | head -6
echo

echo "----- Logged In Users Details -----"
w
echo

echo "----- System Load Average Details -----"
top -bn1 | head -15
echo
