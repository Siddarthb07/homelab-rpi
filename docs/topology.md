# Homelab topology (sanitized)

ASCII sketch of the intended layout. Replace `pi.lan` / `192.168.x.x` with whatever you use locally (or Tailscale names). Do **not** commit your real LAN map if it includes ISP CPE identifiers or personal SSIDs.

```
                     ┌─────────────────┐
                     │  Upstream router │
                     │  (ISP / home GW) │
                     └────────┬────────┘
                              │
              ┌───────────────┴───────────────┐
              │                               │
      ┌───────▼────────┐              ┌───────▼────────┐
      │  Clients / WiFi │              │ Raspberry Pi   │
      │  laptops, phone │              │  (Docker host) │
      └────────────────┘              │                │
                                      │  eth0 / wlan0  │
                                      │       │        │
                                      │  ┌────▼────┐   │
                                      │  │ Pi-hole │   │
                                      │  │ DNS:53  │   │
                                      │  └────┬────┘   │
                                      │       │        │
                                      │  ┌────▼────┐   │
                                      │  │ Samba   │──►│ USB / NVMe
                                      │  │ Jellyfin│   │  MEDIA_ROOT
                                      │  │ Prom/Graf│  │
                                      │  └─────────┘   │
                                      └────────────────┘
```

## Trust boundaries

1. **SD card** — OS + Docker only. Treat as replaceable.
2. **Data disk** — media, backups, compose bind mounts. This is what you actually care about.
3. **DNS path** — clients point at the Pi for recursive DNS; Pi forwards to upstream (Cloudflare/Quad9/router). If the Pi dies, have a fallback DNS on the router.
4. **Remote access** — prefer Tailscale / WireGuard over port-forwarding Jellyfin or Samba.

## Naming conventions used in templates

| Placeholder | Meaning |
| --- | --- |
| `pi.lan` | mDNS / local DNS name for the Pi |
| `MEDIA_ROOT` | Absolute path to the data disk media library |
| `BACKUP_ROOT` | Absolute path for rsync / restic targets |
| `SAMBA_USER` | Non-root share account |
| `TZ` | IANA timezone, e.g. `Asia/Kolkata` |
