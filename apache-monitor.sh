#!/bin/bash

SERVICE="apache2"

echo "Checking status of $SERVICE..."

if systemctl is-active --quiet "$SERVICE"; then
    echo "SUCCESS: $SERVICE is already running."
else
    echo "WARNING: $SERVICE is stopped. Attempting to restart..."
    sudo systemctl start "$SERVICE"

    if systemctl is-active --quiet "$SERVICE"; then
        echo "SUCCESS: $SERVICE was restarted and is now running."
    else
        echo "ERROR: Failed to restart $SERVICE. Check logs using 'sudo journalctl -u $SERVICE'."
        exit 1
    fi
fi
