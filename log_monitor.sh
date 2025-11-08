#!/bin/bash
# log_monitor.sh - Checks system logs for warnings/errors

LOG_FILE="/var/log/syslog"
OUTPUT_FILE="$HOME/system_maintenance_suite/logs/log_report_$(date +%Y-%m-%d).txt"

echo "Checking logs for warnings and errors..."
grep -iE "error|fail|warning" "$LOG_FILE" > "$OUTPUT_FILE"

LINES=$(wc -l < "$OUTPUT_FILE")
if [ "$LINES" -gt 0 ]; then
    echo "Found $LINES issues. Saved to $OUTPUT_FILE"
else
    echo "No issues found in logs."
fi

