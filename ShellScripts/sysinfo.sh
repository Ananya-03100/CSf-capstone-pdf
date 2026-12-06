#!/usr/bin/env bash
# Author: Ananya Amoli (Roll No: 2601722001)
# Script: sysinfo.sh - System Information Report

set -u

STUDENT_NAME="Ananya Amoli"
ROLL_NO="2601722001"
CURRENT_DATE="$(date '+%Y-%m-%d %H:%M:%S')"

echo "============================================================"
echo "SYSTEM INFORMATION REPORT | ${STUDENT_NAME} (${ROLL_NO}) | ${CURRENT_DATE}"
echo "============================================================"

if command -v lscpu >/dev/null 2>&1; then
  CPU_MODEL="$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
  CPU_CORES="$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
else
  CPU_MODEL="$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)"
  CPU_CORES="$(grep -c '^processor' /proc/cpuinfo)"
fi

echo "CPU Model : ${CPU_MODEL:-Unknown CPU}"
echo "CPU Cores : ${CPU_CORES:-Unknown}"

echo ""
echo "--- Memory Usage (free -h + awk) ---"
free -h | awk '/^Mem:/ {printf "Total Memory: %s | Used Memory: %s | Free Memory: %s\n", $2, $3, $4}'

echo ""
echo "--- Top 3 Processes by CPU Usage ---"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 4

echo "============================================================"
echo "Report generated successfully"
echo "============================================================"
