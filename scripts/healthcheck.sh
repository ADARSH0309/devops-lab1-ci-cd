#!/usr/bin/env bash

TARGET_URL="http://localhost:3000/health"
MAX_ATTEMPTS=10
DELAY=3

echo "[HEALTH] Probing endpoint: ${TARGET_URL}"

for i in $(seq 1 $MAX_ATTEMPTS); do
    echo "[HEALTH] Attempt ${i}/${MAX_ATTEMPTS}..."
    HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "${TARGET_URL}" || echo "000")
    
    if [ "$HTTP_CODE" -eq 200 ]; then
        echo "[HEALTH] Success! Service is operational (HTTP 200)."
        exit 0
    fi
    
    sleep $DELAY
done

echo "[HEALTH] Failure! Service failed to respond with HTTP 200 after ${MAX_ATTEMPTS} attempts."
exit 1
