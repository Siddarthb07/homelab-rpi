# First boot checklist (Raspberry Pi OS 64-bit)

1. Flash Raspberry Pi OS Lite (64-bit), enable SSH via imager, set a strong user password.
2. Update: `sudo apt update && sudo apt full-upgrade -y`
3. Attach and mount the data disk (label it, add `/etc/fstab` with `nofail`).
4. Install Docker: follow current Docker docs for Debian bookworm / Pi OS.
5. Clone this repo, copy `compose/.env.example` → `compose/.env`, fill paths + passwords.
6. Seed Prometheus config: `mkdir -p "$CONFIG_ROOT/prometheus" && cp configs/prometheus/prometheus.yml "$CONFIG_ROOT/prometheus/"`
7. `docker compose -f compose/docker-compose.yml up -d`
8. Point DHCP DNS at the Pi; verify with `nslookup example.com` from a client.
9. Optional: install Tailscale; restrict Samba / Grafana to Tailscale ACLs.

## Backup dry-run

```bash
./scripts/backup-dry-run.sh
```

Uses `rsync --dry-run` against `$BACKUP_ROOT` — edit the script for your sources.
