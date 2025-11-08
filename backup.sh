#!/bin/bash
# backup.sh - Automated backup script

read -p "Enter folder path to back up (default: $HOME): " SOURCE
SOURCE=${SOURCE:-$HOME}   # If user presses Enter, use $HOME

DEST="$HOME/system_maintenance_suite/backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$DEST/backup_$DATE.tar.gz"

echo "Backing up $SOURCE..."
tar -czf "$BACKUP_FILE" "$SOURCE" 2>> logs/backup_error.log

if [ $? -eq 0 ]; then
    echo "Backup completed: $BACKUP_FILE"
else
    echo "Backup failed. Check logs/backup_error.log"
fi
