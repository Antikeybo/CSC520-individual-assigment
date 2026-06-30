#!/bin/bash

# a. Welcome message
echo "Welcome! This system info script is created by Zulhilmi"

echo "------------------------"

# f. Log file (saved with date)
LOGFILE=~/linux_assigment/logs/system_log_$(date +%Y%m%d).log

# Save output to both screen and file
exec > >(tee -a "$LOGFILE") 2>&1

# b. Current date and time
echo "Current Date and Time:"
date

echo "------------------------"

# c. Disk usage
echo "Disk Usage:"
df -h

echo "------------------------"

# d. Memory usage
echo "Memory Usage:"
free -h

echo "------------------------"

# e. Top 5 processes by CPU usage
echo "Top 5 Processes by CPU Usage:"
ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 6
