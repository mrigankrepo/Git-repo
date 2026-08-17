#!/bin/bash

LOG_FILE="System_Report.log"
TIMESTAMP=$(date "+%Y-%M-%D %HH:%MM:%SS")

echo "--------------------------------------" >> "$LOG_FILE"
echo "System Report Generated At: $TIMESTAMP" >> "$LOG_FILE"
echo "Disk Usage:" >> "$LOG_FILE"

df -h / | tail -1 | awk '{print "Used : " $3 " | Available : " $4 " | Capacity : " $5 }' >> "$LOG_FILE"

echo "---------------------------------------" >> "$LOG_FILE"
echo "Memory Usage:" >> "$LOG_FILE"

free -h | grep Mem | awk '{print "Total: " $1 " | Used: " $2 " | Free: " $3 }' >> "$LOG_FILE"

echo "==================================" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"
