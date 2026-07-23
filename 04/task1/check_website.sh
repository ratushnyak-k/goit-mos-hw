#!/bin/bash

LOG_FILE="website_status.log"

WEBSITES=(
  "https://google.com"
  "https://facebook.com"
  "https://twitter.com"
)

> "$LOG_FILE"

echo "Starting websites check..."

for SITE in "${WEBSITES[@]}"; do
  STATUS_CODE=$(curl -s -L -o /dev/null -w "%{http_code}" "$SITE")

  if [ "$STATUS_CODE" -eq 200 ]; then
    echo "$SITE is UP" >> "$LOG_FILE"
  else
    echo "$SITE is DOWN (status: $STATUS_CODE)" >> "$LOG_FILE"
  fi
done

echo "Results have been written to $LOG_FILE"