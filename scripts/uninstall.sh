#!/usr/bin/env bash
set -Eeuo pipefail

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
BACKUP_ROOT="$DATA_DIR/kali-nexus/backups"
MANAGED=(hypr waybar wofi kitty mako)

die() { printf 'Kali Nexus uninstall: %s\n' "$*" >&2; exit 1; }
log() { printf '[Kali Nexus uninstall] %s\n' "$*"; }

[[ "$EUID" -ne 0 ]] || die "Do not run as root. Run ./scripts/uninstall.sh as your normal user."
[[ -f "$STATE_DIR/source" ]] || die "No Kali Nexus installation marker found at $STATE_DIR/source. Nothing was changed."

LATEST_BACKUP=""
if [[ -f "$STATE_DIR/last-backup" ]]; then
  STAMP="$(<"$STATE_DIR/last-backup")"
  [[ "$STAMP" =~ ^[0-9]{8}-[0-9]{6}$ ]] || die "Invalid backup marker; refusing to guess which backup to restore."
  [[ -d "$BACKUP_ROOT/$STAMP" ]] && LATEST_BACKUP="$BACKUP_ROOT/$STAMP"
fi

printf '\nThis will remove Kali Nexus managed configuration folders:\n'
for name in "${MANAGED[@]}"; do
  [[ -e "$CONFIG_DIR/$name" || -L "$CONFIG_DIR/$name" ]] && printf '  - %s\n' "$CONFIG_DIR/$name"
done

if [[ -n "$LATEST_BACKUP" ]]; then
  printf '\nPrevious configurations will be restored from:\n  %s\n' "$LATEST_BACKUP"
else
  printf '\nNo valid previous configuration backup was recorded. Managed folders will be removed.\n'
fi
printf '\nInstalled packages, personal wallpapers, XFCE, and your display manager will NOT be removed.\n'

if [[ "${1:-}" == "--yes" ]]; then
  :
else
  [[ $# -eq 0 ]] || die "Usage: ./scripts/uninstall.sh [--yes]"
  read -r -p "Continue? [y/N] " answer
  [[ "$answer" =~ ^([yY]|[yY][eE][sS])$ ]] || { log "Cancelled; no files changed."; exit 0; }
fi

mkdir -p "$CONFIG_DIR"
for name in "${MANAGED[@]}"; do
  target="$CONFIG_DIR/$name"
  saved=""
  [[ -n "$LATEST_BACKUP" ]] && saved="$LATEST_BACKUP/$name"

  if [[ -e "$target" || -L "$target" ]]; then
    rm -rf -- "$target"
    log "Removed managed configuration: $name"
  fi

  if [[ -n "$saved" && ( -e "$saved" || -L "$saved" ) ]]; then
    cp -a -- "$saved" "$CONFIG_DIR/"
    log "Restored previous configuration: $name"
  fi
done

log "Rollback complete."
[[ -z "$LATEST_BACKUP" ]] || log "Backup retained at $LATEST_BACKUP"
log "Installed packages and personal wallpapers remain. Log out and select your previous desktop session."
