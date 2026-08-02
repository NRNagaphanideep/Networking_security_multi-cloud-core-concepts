#!/bin/bash

LOG_FILE="/home/phanimani6765/devops-learning/shell-scripting-realscenarios/server_health.log"

echo "========================================" >> $LOG_FILE
echo "Health Check Timestamp: $(date)" >> $LOG_FILE
echo "----------------------------------------" >> $LOG_FILE

# 1. Memory Usage
echo "[+] Memory Status:" >> $LOG_FILE
free -m | grep "Mem:" >> $LOG_FILE

# 2. Disk Usage
echo "[+] Disk Space Status:" >> $LOG_FILE
df -h / | tail -n 1 >> $LOG_FILE

# 3. SSH Service Status
echo "[+] SSH Service Status:" >> $LOG_FILE
systemctl is-active ssh >> $LOG_FILE

echo "========================================" >> $LOG_FILE
echo "" >> $LOG_FILE
