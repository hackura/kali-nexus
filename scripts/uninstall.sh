#!/usr/bin/env bash
set -Eeuo pipefail
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/kali-nexus/backups"
MANAGED=(hypr waybar wofi kitty mako)

[[ "$EUID" -ne 0 ]] || { echo "Run as your normal user, not root."; exit 1; }
[[ -d "$BACKUP_DIR" ]] || { echo "No Kali Nexus backups found."; exit 1; }
LATEST="$(find "$BACKUP_DIR" -mindepth 1 -maxdepth 1 -type d -printf '%f\\n' | sort | tail -n 1)"
[[ -n "$LATEST" ]] || { echo "No backup directory found."; exit 1; }

echo "Restoring configuration backup: $LATEST"
for name in "${MANAGED[@]}"; do
  if [[ -d "$BACKUP_DIR/$LATEST/$name" ]]; then
    rm -rf -- "$CONFIG_DIR/$name"
    mkdir -p "$CONFIG_DIR/$name"
    cp -a "$BACKUP_DIR/$LATEST/$name/." "$CONFIG_DIR/$name/"
    echo "Restored $name"
  else
    echo "No previous $name directory was backed up; leaving it untouched."
  fi
done
echo "Rollback complete. Installed packages and personal wallpaper files remain."
