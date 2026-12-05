#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/kali-nexus/backups"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"

MANAGED=(hypr waybar wofi kitty mako)
# Kali packages the Mako notification daemon as mako-notifier.
REQUIRED=(hyprland waybar wofi kitty hyprlock hypridle mako-notifier swaybg)
OPTIONAL=(grim slurp wl-clipboard brightnessctl playerctl thunar pavucontrol pipewire wireplumber xdg-desktop-portal-hyprland)

die() { printf 'Kali Nexus: %s\n' "$*" >&2; exit 1; }
log() { printf '\n[Kali Nexus] %s\n' "$*"; }

[[ "$EUID" -ne 0 ]] || die "Do not run as root. Run ./install.sh as your normal user."
[[ -d "$ROOT/config" ]] || die "Run this script from the cloned repository."
command -v apt-get >/dev/null 2>&1 || die "This installer supports Kali/Debian systems using apt."

log "Refreshing APT metadata and checking package availability..."
sudo -v
sudo apt-get update

MISSING_REQUIRED=()
for pkg in "${REQUIRED[@]}"; do
  if ! apt-cache show "$pkg" >/dev/null 2>&1; then
    MISSING_REQUIRED+=("$pkg")
  fi
done

if (("${#MISSING_REQUIRED[@]}")); then
  die "Required packages are unavailable in your configured APT repositories: ${MISSING_REQUIRED[*]}. No user configuration has been changed. Check your Kali release and official package sources; this script will not add third-party repositories."
fi

AVAILABLE=("${REQUIRED[@]}")
MISSING_OPTIONAL=()
for pkg in "${OPTIONAL[@]}"; do
  if apt-cache show "$pkg" >/dev/null 2>&1; then
    AVAILABLE+=("$pkg")
  else
    MISSING_OPTIONAL+=("$pkg")
  fi
done

if (("${#MISSING_OPTIONAL[@]}")); then
  log "Skipping optional packages not found: ${MISSING_OPTIONAL[*]}"
fi

log "Installing desktop components..."
sudo apt-get install -y "${AVAILABLE[@]}"

STAMP="$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR/$STAMP" "$STATE_DIR" "$CONFIG_DIR"

for name in "${MANAGED[@]}"; do
  if [[ -e "$CONFIG_DIR/$name" ]]; then
    cp -a "$CONFIG_DIR/$name" "$BACKUP_DIR/$STAMP/"
    log "Backed up existing $name configuration."
  fi
done

for name in "${MANAGED[@]}"; do
  if [[ -d "$ROOT/config/$name" ]]; then
    mkdir -p "$CONFIG_DIR/$name"
    cp -a "$ROOT/config/$name/." "$CONFIG_DIR/$name/"
  fi
done

printf '%s\n' "$STAMP" > "$STATE_DIR/last-backup"
printf '%s\n' "$ROOT" > "$STATE_DIR/source"

log "Configuration installed. XFCE has not been removed or modified."
log "Log out and choose Hyprland from your login screen. Keep XFCE as fallback."
