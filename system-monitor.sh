#!/bin/bash

# ==========================================
# Basic System Monitoring and Alerting Script
# ==========================================

# 1. Set Thresholds (in percentage)
DISK_THRESHOLD=80
MEM_THRESHOLD=80

# 2. Set Log File Name
LOG_FILE="system_monitor.log"

# Helper function to print to screen AND save to the log file
log_message() {
    echo "$1" \vert{} tee -a "$LOG_FILE"
}

log_message "=========================================="
log_message "System Health Report - $(date)"
log_message "=========================================="

# 3. Check Disk Usage (Root partition '/')
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
log_message "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    log_message "[ALERT] Disk usage is above ${DISK_THRESHOLD}%!"
else
    log_message "[OK] Disk usage is within safe limits."
fi

# 4. Check Memory (RAM) Usage
MEM_USAGE=$(free | awk '/Mem:/ {printf("%.0f", $3/$2 * 100)}')
log_message "Memory Usage: ${MEM_USAGE}%"

if [ "$MEM_USAGE" -gt "$MEM_THRESHOLD" ]; then
    log_message "[ALERT] Memory usage is above ${MEM_THRESHOLD}%!"
else
    log_message "[OK] Memory usage is within safe limits."
fi

# 5. Show Top 5 CPU-Consuming Processes
log_message ""
log_message "--- Top 5 CPU-Consuming Processes ---"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6 | tee -a "$LOG_FILE"

# 6. Show Top 5 Memory-Consuming Processes
log_message ""
log_message "--- Top 5 Memory-Consuming Processes ---"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6 | tee -a "$LOG_FILE"

log_message "=========================================="
log_message ""
