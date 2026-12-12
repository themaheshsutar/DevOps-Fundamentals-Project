#!/bin/bash

echo "=========================================="
echo "        SERVER HEALTH CHECK REPORT        "
echo "        Date: $(date)"
echo "=========================================="

echo -e "\n--- CPU Usage ---"
top -bn2 -d 1 | grep "Cpu(s)" | tail -n 1 | awk -F'[, ]+' '{for(i=1;i<=NF;i++) if($i=="id") idle=$(i-1); printf "CPU Used: %.2f%% (Idle: %.2f%%)\n", 100-idle, idle}'

echo -e "\n--- Memory Usage ---"
free -h

echo -e "\n--- Disk Usage ---"
df -h /

echo -e "\n--- Server Uptime ---"
uptime -p

echo -e "\n--- Logged-in Users ---"
w

echo -e "\n--- Top 10 Running Processes (by CPU) ---"
ps aux --sort=-%cpu | head -n 11

echo -e "\nTotal Running Processes: $(ps -e --no-headers | wc -l)"
echo "=========================================="
