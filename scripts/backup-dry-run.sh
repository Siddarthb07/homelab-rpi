#!/usr/bin/env bash
# Dry-run rsync of important paths → BACKUP_ROOT.
# Edit SOURCES to match your machine. Requires rsync.
set -euo pipefail

BACKUP_ROOT="${BACKUP_ROOT:-/mnt/data/backups}"
STAMP="$(date +%Y%m%d)"
DEST="${BACKUP_ROOT}/dry-run/${STAMP}"

SOURCES=(
  "${HOME}/.ssh/config"          # not private keys
  "/etc/fstab"
  "${CONFIG_ROOT:-/mnt/data/homelab-config}"
)

mkdir -p "$DEST"
echo "Dry-run backup → $DEST"
for src in "${SOURCES[@]}"; do
  if [[ -e "$src" ]]; then
    rsync -a --dry-run --itemize-changes "$src" "$DEST/" || true
  else
    echo "skip missing: $src"
  fi
done
echo "Done (no files written except empty dest dir)."
