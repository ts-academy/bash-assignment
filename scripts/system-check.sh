#!/bin/bash

mkdir -p ../logs
log_file="../logs/system_report.log"

echo "SYSTEM CHECK REPORT"
echo -e "Disk usage"
df -h

echo -e "memory usage"
free -m

echo -e "cpu load"
uptime

echo -e"running process"
ps aux | wc -l
