#!/usr/bin/env bash
# Author: Ananya Amoli (Roll No: 2601722001)
# Script: backup.sh - Folder Backup Automation

set -euo pipefail

if [ "$#" -lt 1 ] || [ -z "${1:-}" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_FOLDER="$1"

if [ ! -d "$SOURCE_FOLDER" ]; then
  echo "Error: Directory '$SOURCE_FOLDER' does not exist."
  exit 1
fi

BACKUP_DIR="${HOME}/backups"
mkdir -p "$BACKUP_DIR"

FOLDER_NAME="$(basename "$(realpath "$SOURCE_FOLDER")")"
TIMESTAMP="$(date '+%Y%m%d_%H%M%S')"
ARCHIVE_FILE="${BACKUP_DIR}/${FOLDER_NAME}_backup_${TIMESTAMP}.tar.gz"

tar -czf "$ARCHIVE_FILE" -C "$(dirname "$(realpath "$SOURCE_FOLDER")")" "$FOLDER_NAME"
echo "Backup created successfully: $ARCHIVE_FILE"
