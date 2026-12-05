#!/bin/bash
# sysinfo.sh - Prints a quick system summary
echo "User:    $(whoami)"
echo "Host:    $(hostname)"
echo "Kernel:  $(uname -r)"
echo "Uptime:  $(uptime -p)"
echo "Disk:    $(df -h / | awk 'NR==2 {print $3 " used of " $2}')"
echo "Memory:  $(free -h | awk '/Mem:/ {print $3 " used of " $2}')"
