#!/bin/bash
LOGFILE="$HOME/server-monitor.log"
log_error() {
    echo "$(date) - ERROR: $1" >> "$LOGFILE"
}
echo "===== Monitoring started: $(date) =====" >> "$LOGFILE"

echo "================================"
echo "     LINUX SERVER MONITOR"
echo "================================"

echo "Current user: $(whoami)"
echo "Hostname: $(hostname)"
echo "Date: $(date)"

echo "===== DISK SPACE CHECK ====="

df -h /

usage=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Disk usage: $usage%"

if [ "$usage" -ge 80 ]; then
    echo "WARNING: Disk usage is HIGH!"
    echo "$(date) - WARNING: Disk usage is ${usage}%" >> "$LOGFILE"
else
    echo "Disk usage is NORMAL."
fi

echo "Disk check completed."

memory_usage=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

echo "Memory usage: $memory_usage%"

if [ "$memory_usage" -ge 80 ]; then
    echo "WARNING: Memory usage is HIGH!"
    log_error "Memory usage is ${memory_usage}%"
else
    echo "Memory usage is NORMAL."
fi

echo ""
echo "===== DEVOPS TOOL CHECK ====="

for tool in git docker curl python3
do
    if command -v "$tool" >/dev/null 2>&1; then
        echo "$tool is INSTALLED"
    else
        echo "$tool is NOT INSTALLED"
    fi
done

echo "Tool check completed."


echo "===== Monitoring completed: $(date) =====" >> "$LOGFILE"




echo ""
echo "================================"
echo "SERVER MONITORING COMPLETED"
echo "================================"
echo "Results saved to: $LOGFILE"
