#!/bin/bash

THRESHOLD=80
LOG_FILE="disk_alert.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | tr -d '%')

if [ "$DISK_USAGE" -gt "$THRESHOLD" ]; then
    echo "[$TIMESTAMP] Warning! Disk Usage is more than threshold at $DISK_USAGE%" | tee -a "$LOG_FILE"
else
    echo "[$TIMESTAMP] Disk Usage is running fine at $DISK_USAGE%" | tee -a "$LOG_FILE"
fi

