#!/usr/bin/env bash
# backup.sh - compress a folder into a timestamped .tar.gz and log it
# Usage: ./backup.sh /path/to/folder
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <folder-to-backup>" >&2
  exit 1
fi

SRC="${1%/}"
if [[ ! -d "$SRC" ]]; then
  echo "Error: '$SRC' is not an existing directory." >&2
  exit 1
fi

NAME=$(basename "$SRC")
DEST="$HOME/${NAME}_Backups"
STAMP=$(date '+%Y-%m-%d_%H-%M-%S')
ARCHIVE="$DEST/backup_${STAMP}.tar.gz"

mkdir -p "$DEST"
tar -czf "$ARCHIVE" -C "$(dirname "$SRC")" "$NAME"
SIZE=$(du -h "$ARCHIVE" | cut -f1)

echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS | Source: $SRC | File: $(basename "$ARCHIVE") | Size: $SIZE" >> "$DEST/backup.log"

echo "------------------------------------------------------------"
echo "Backup Successful!"
echo "Backup File : $(basename "$ARCHIVE")"
echo "Backup Size : $SIZE"
echo "Saved At    : $ARCHIVE"
echo "------------------------------------------------------------"
