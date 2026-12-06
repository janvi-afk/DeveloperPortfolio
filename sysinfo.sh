#!/usr/bin/env bash
# sysinfo.sh - prints a workstation diagnostic report
set -euo pipefail

AUTHOR="Janvi"
ROLL="2601060100"

line() { printf '=%.0s' {1..64}; echo; }

cpu_model=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/,"",$2); print $2; exit}')
cores=$(nproc)
read -r mem_total mem_used mem_avail < <(free -h | awk '/^Mem:/ {print $2, $3, $7}')

line
echo "              DEVELOPER WORKSTATION SYSTEM REPORT"
line
echo "Author Name   : $AUTHOR"
echo "Roll No.      : $ROLL"
echo "Generated On  : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "Hostname      : $(hostname)"
echo "Kernel        : $(uname -sr)"
echo
echo "[+] CPU Information:"
echo "    CPU Model   : $cpu_model"
echo "    Total Cores : $cores"
echo
echo "[+] Memory Utilization:"
echo "    Total Memory: $mem_total"
echo "    Used Memory : $mem_used"
echo "    Available   : $mem_avail"
echo
echo "[+] Top 3 processes by CPU:"
ps aux --sort=-%cpu | awk 'NR<=4 {printf "    %-8s %-8s %-5s %-5s %s\n", $2, $1, $3, $4, $11}'
line
echo "Report generated successfully."
