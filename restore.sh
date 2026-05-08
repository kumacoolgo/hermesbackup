#!/bin/bash
# Restore Hermes Agent skills from backup
set -e

BACKUP_URL="https://github.com/kumacoolgo/hermesbackup/raw/main/hermes-skills-backup.tar.gz"
SKILLS_DIR="${HOME}/.hermes/skills"

echo "Downloading skills backup..."
curl -L -o /tmp/hermes-skills-backup.tar.gz "$BACKUP_URL"

echo "Extracting to ${SKILLS_DIR}..."
mkdir -p "$SKILLS_DIR"
tar -xzf /tmp/hermes-skills-backup.tar.gz -C /tmp

# Extract bundled skills
if [ -d /tmp/skills ]; then
  cp -r /tmp/skills/* "$SKILLS_DIR/"
fi

# Extract user skills  
if [ -d "/tmp/root/.hermes/skills" ]; then
  cp -r /tmp/root/.hermes/skills/* "$SKILLS_DIR/"
fi

rm -rf /tmp/skills /tmp/root
echo "Done! Skills restored to: ${SKILLS_DIR}"
