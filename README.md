# homelab-rpi

Sanitized notes for a **Raspberry Pi homelab**: NAS, media, DNS ad-blocking, monitoring, and small distributed experiments.

This repo is **documentation + templates only**. Hostnames, IPs, and secrets are placeholders. Copy the examples, fill `.env` locally, and never commit real credentials.

## Stack (current target)

| Layer | Role | Template |
| --- | --- | --- |
| Storage | Samba / NFS share for backups + media | [`configs/samba/smb.conf.example`](configs/samba/smb.conf.example) |
| Media | Jellyfin (or similar) behind LAN-only bind | [`compose/docker-compose.yml`](compose/docker-compose.yml) |
| DNS | Pi-hole (or AdGuard Home) on the Pi | compose service `pihole` |
| Monitor | Prometheus node exporter + optional Grafana | compose services `node-exporter`, `grafana` |
| Ops | Watchtower-style updates **off by default** | commented stub in compose |

Topology sketch: [`docs/topology.md`](docs/topology.md)

## Quick start (on the Pi)

```bash
git clone https://github.com/Siddarthb07/homelab-rpi.git
cd homelab-rpi
cp compose/.env.example compose/.env
# edit compose/.env — passwords, TZ, paths under /mnt/...
docker compose -f compose/docker-compose.yml up -d
```

Requires Docker Engine + Compose plugin on Raspberry Pi OS (64-bit preferred).

## Safety

- Never commit real `.env`, Wi-Fi PSKs, SSH private keys, or LAN hostnames that identify your home.
- Prefer bind mounts under a dedicated disk (USB HDD / NVMe) — not the SD card root.
- Expose services on **LAN / Tailscale** only unless you knowingly harden for the public internet.
- Rotate any password that ever touched a screenshot or chat log.

## Repo layout

```
compose/          docker compose + .env.example
configs/          scrubbed config snippets (Samba, Pi-hole, Prometheus)
docs/             topology + runbooks
scripts/          helper shell (mount checks, backup dry-run)
```

## Status

Living notes — templates are intentionally generic so they stay publishable. Swap placeholders (`MEDIA_ROOT`, `SAMBA_USER`, `PIHOLE_PASSWORD`) for your machine.

## License

MIT © Siddarth Boggarapu
