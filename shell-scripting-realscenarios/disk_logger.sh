#!/bin/bash
echo "=== Disk Check at $(date) ===" >> /home/phanimani6765/devops-learning/shell-scripting-realscenarios/disk_usage.log
df -h / >> /home/phanimani6765/devops-learning/shell-scripting-realscenarios/disk_usage.log
echo "" >> /home/phanimani6765/devops-learning/shell-scripting-realscenarios/disk_usage.log

