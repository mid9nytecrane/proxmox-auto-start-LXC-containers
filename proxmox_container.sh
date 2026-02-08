#!/usr/bin/env bash 

# pct list provides status of all containers on the host
echo "--- Container (LXC) Status ---"

pct list | tail -n +2 | while read -r VMID STATUS NAME; do
    echo "Checking Container: $VMID ($NAME) - Status: $STATUS"
    if [[ "$STATUS" == "running" ]]; then 
        echo "✅Container $VMID ($NAME) is running..."
    elif [[ "$STATUS" == "stopped" ]]; then
        echo "Container $VMID ($NAME) is not running.Attempting to start..."
        # Start the container and check if it was successful
        if pct start "$VMID"; then 
            echo "✅Successfully started Container $VMID ($NAME)."
        else 
            echo "❌Failed to start Container $VMID ($NAME). Please check the logs for more details."
        fi
    else
        echo "Container $VMID ($NAME) is in an unknown state: $STATUS.
    fi
    echo "-----------------------------------"
done