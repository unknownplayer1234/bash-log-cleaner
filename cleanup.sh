#!/bin/bash

TARGET_DIR="./logs"
DAYS_OLD=7

echo "Scanning $TARGET_DIR for log files older than $DAYS_OLD days..."

if [ -d "$TARGET_DIR" ]; then
  find "$TARGET_DIR" -type f -name "*.log" -mtime +$DAYS_OLD -exec rm -f {} \;
  echo "Cleanup complete."
else
  echo "Directory $TARGET_DIR does not exist. Nothing to clean."
fi

