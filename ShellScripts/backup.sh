#!/bin/bash
# Author: Nikhil Nehra
# Folder Backup Automation

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE="$BACKUP_DIR/$FILENAME"

if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$ARCHIVE" | awk '{print $1}')
    echo "Backup created successfully: $FILENAME"
    echo "Backup size: $SIZE"
    echo "$(date): SUCCESS - $FILENAME - $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "$(date): FAILED - $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
