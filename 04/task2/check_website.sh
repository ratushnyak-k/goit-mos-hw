#!/bin/bash

websites=(
    "https://google.com"
    "https://facebook.com"
    "https://twitter.com"
)

LOG_FILE="website_status.log"

> "$LOG_FILE"

for site in "${websites[@]}"; do
    status_code=$(curl -L -o /dev/null -s -w "%{http_code}" "$site")

    if [ "$status_code" -eq 200 ]; then
        echo "<$site> is UP" | tee -a "$LOG_FILE"
    else
        echo "<$site> is DOWN (status: $status_code)" | tee -a "$LOG_FILE"
    fi
done

echo ""
echo "Результати збережено у файл: $LOG_FILE"
