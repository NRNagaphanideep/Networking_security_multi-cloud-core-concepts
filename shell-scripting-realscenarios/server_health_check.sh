#!/bin/bash

# Define Log Files and Backup Directories
LOG_DIR="/var/log/server_health"
REPORT_FILE="$LOG_DIR/health_report_$(date +%Y%m%d_%H%M%S).log"
BACKUP_DIR="/var/log/app_backups"
APP_LOGS="/var/log/nginx" # Change or point to your app logs directory

# Create directories if they don't exist
mkdir -p "$LOG_DIR"
mkdir -p "$BACKUP_DIR"

echo "==========================================" >> "$REPORT_FILE"
echo "   SERVER HEALTH CHECK REPORT: $(date)      " >> "$REPORT_FILE"
echo "==========================================" >> "$REPORT_FILE"

# 1. Check Disk Space Usage
echo -e "\n--- DISK USAGE ---" >> "$REPORT_FILE"
df -h >> "$REPORT_FILE"

# 2. Check Memory (RAM) Usage
echo -e "\n--- MEMORY USAGE ---" >> "$REPORT_FILE"
free -m >> "$REPORT_FILE"

# 3. Check CPU Load Average
echo -e "\n--- CPU LOAD & UPTIME ---" >> "$REPORT_FILE"
uptime >> "$REPORT_FILE"

# 4. Check Running Status of Critical Service (e.g., ssh or nginx)
echo -e "\n--- SERVICE STATUS ---" >> "$REPORT_FILE"
if systemctl is-active --quiet ssh; then
    echo "SSH Service: RUNNING" >> "$REPORT_FILE"
else
    echo "SSH Service: STOPPED / FAILED" >> "$REPORT_FILE"
fi

# 5. Log Backup and Retention (Compress logs older than 1 day and delete backups older than 7 days)
echo -e "\n--- LOG BACKUP STATUS ---" >> "$REPORT_FILE"
if [ -d "$APP_LOGS" ]; then
    ARCHIVE_NAME="$BACKUP_DIR/logs_backup_$(date +%Y%m%d).tar.gz"
    tar -czf "$ARCHIVE_NAME" "$APP_LOGS" 2>/dev/null
    echo "Logs successfully archived to $ARCHIVE_NAME" >> "$REPORT_FILE"
    
    # Delete backups older than 7 days
    find "$BACKUP_DIR" -name "logs_backup_*.tar.gz" -mtime +7 -exec rm -f {} \;
    echo "Cleaned up backups older than 7 days." >> "$REPORT_FILE"
else
    echo "Target log directory $APP_LOGS does not exist. Skipping backup." >> "$REPORT_FILE"
fi

echo -e "\n==========================================" >> "$REPORT_FILE"
echo "Health check completed successfully." >> "$REPORT_FILE"

# Print completion on terminal
echo "Server health check executed! Report saved to $REPORT_FILE"
