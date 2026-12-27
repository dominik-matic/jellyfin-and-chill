# jellyfin-and-chill

Jellyfin on a Raspberry Pi. Clone this repo to `/home/pi/jellyfin` on the Pi: `config/`, `cache/` and
`media/` are Jellyfin's data directories.

## External drives

`make devices` installs udev rules and systemd mount units that mount a drive when it's plugged in
and bind-mount its media into `media/`. Configure them in `devices_config/mounts.conf`; see
[devices_config/README.md](devices_config/README.md). `make uninstall_devices` removes them.

## Deployment

`deploy/` holds the Kubernetes manifests. Flux applies them from the
[homelab](https://github.com/dominik-matic/homelab) cluster:

- Jellyfin, pinned to the Pi, using the directories above. Port 8096 is open on the LAN.
- Caddy terminates TLS for `jellyfin.dominikmatic.com` on the Pi's port 443 and gets its certificate
  through TLS-ALPN-01.
- A `TLSRoute` on the cluster Gateway passes `jellyfin.dominikmatic.com` through Hetzner to Caddy.
- Two CronJobs keep the DNS record pointed at the Pi when its public IP answers on 443, and at
  Hetzner otherwise.

The dddns API token is in `deploy/dddns-token.sops.yaml`, encrypted with SOPS (`sops edit` to change it).
