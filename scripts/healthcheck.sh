#!/usr/bin/env bash
# Quick health check for compose services + disk mounts.
set -euo pipefail

echo "== mounts =="
df -h | grep -E 'Filesystem|/mnt/data' || true

echo "== docker =="
if command -v docker >/dev/null; then
  docker compose -f "$(dirname "$0")/../compose/docker-compose.yml" ps || true
else
  echo "docker not installed"
fi

echo "== dns (local) =="
getent hosts pi.lan 2>/dev/null || true
