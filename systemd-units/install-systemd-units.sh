#!/bin/bash
set -euo pipefail

UNIT_SRC_DIR="/home/pi/jellyfin/systemd-units"
SYSTEMD_DIR="/etc/systemd/system"

units=(
  "home-pi-jellyfin-media-ssd.mount"
  "home-pi-jellyfin-media-ssd.automount"
  "mnt-ssd.mount"
  "mnt-ssd.automount"
  "restart-jellyfin-docker-after-ssd-plugged-in.service"
)


link_unit() {
  local src="$1"
  local dst="$2"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "Warning: $dst exists and is not a symlink, skipping"
  else
    sudo ln -sf "$src" "$dst"
  fi

}

for unit in "${units[@]}"; do
  echo "Processing $unit..."

  link_unit "$UNIT_SRC_DIR/$unit" "$SYSTEMD_DIR/$unit"

  echo "Reloading systemd daemon..."
  sudo systemctl daemon-reload

  if [[ ! "$unit" == *.mount ]]; then
    echo "Enabling and starting $unit..."
    sudo systemctl enable --now "$unit"
  fi

done

echo "All done."

