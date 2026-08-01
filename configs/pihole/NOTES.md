# Pi-hole notes (sanitized)

After `docker compose up`:

1. Open `http://pi.lan:8080/admin` (or the Pi's LAN IP).
2. Set upstream DNS (Settings → DNS) to something you trust (e.g. `1.1.1.1` + `9.9.9.9`).
3. Point the **router DHCP DNS** at the Pi so clients inherit it — keep a secondary DNS on the router so the house still works if the Pi is down.
4. Export your blocklists / local DNS records occasionally to `$BACKUP_ROOT/pihole/`.

Do not commit Teleporter dumps that include your local DNS hostnames if those names identify people or devices you care about keeping private.
