#!/usr/bin/env bash
# capture_linux_info.sh - saves the CO1 diagnostics to Linux/commands_output.txt
cd "$(dirname "$0")"
{
  for c in "lscpu" "free -h" "lsblk" "uname -a" "ls -la ~" "ps aux | head -10" "df -h"; do
    echo "\$ $c"; bash -c "$c"; echo
  done
} > commands_output.txt 2>&1
echo "Saved to Linux/commands_output.txt"
