#!/bin/bash

SOURCE_DIR="/var/www/html"
BACKUP_DIR="$HOME/Backup"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/website-backup-$TIMESTAMP.tar.gz"

# Create the dedicated backup folder if it does not exist
mkdir -p "$BACKUP_DIR"

echo "Starting backup of $SOURCE_DIR..."

# Compress the website files cleanly without leading slash warnings
tar -czf "$BACKUP_FILE" -C /var/www html

if [ $? -eq 0 ]; then
    echo "SUCCESS: Backup created at $BACKUP_FILE"
    ls -lh "$BACKUP_FILE"
else
    echo "ERROR: Backup failed."
    exit 1
fi
