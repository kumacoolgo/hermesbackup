#!/bin/bash
# Restore Hermes Agent from backup
set -e

BACKUP_URL="https://github.com/kumacoolgo/hermesbackup/raw/main/hermes-agent-backup.tar.gz"
DEST="${HOME}/hermes-agent"

echo "Downloading backup..."
curl -L -o /tmp/hermes-agent-backup.tar.gz "$BACKUP_URL"

echo "Extracting to ${DEST}..."
mkdir -p "$(dirname "$DEST")"
tar -xzf /tmp/hermes-agent-backup.tar.gz -C "$(dirname "$DEST")"

echo "Done! Your hermes-agent is at: ${DEST}"
echo "To run: cd ${DEST} && hermes"
