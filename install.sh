#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
BACKUP_DIR="$DATA_DIR/kali-nexus/backups"
WALLPAPER_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Wallpapers"
MANAGED=(hypr waybar wofi kitty mako)
REQUIRED=(hyprland hyprland-guiutils waybar wofi kitty hyprlock hypridle mako-notifier hyprpaper swaybg thunar xdg-utils grim slurp wl-clipboard)
OPTIONAL=(wf-recorder pulseaudio-utils libnotify-bin xdg-desktop-portal-hyprland pavucontrol brightnessctl playerctl network-manager-gnome hyprpolkitagent xwayland xdg-desktop-portal xdg-desktop-portal-gtk fonts-jetbrains-mono fonts-font-awesome fonts-noto-core fonts-noto-color-emoji)

die() { printf 'Kali Nexus: %s\n' "$*" >&2; exit 1; }
log() { printf '\n[Kali Nexus] %s\n' "$*"; }
package_available() {
  local candidate
  candidate="$(apt-cache policy "$1" 2>/dev/null | awk '/Candidate:/ {print $2; exit}')"
  [[ -n "$candidate" && "$candidate" != "(none)" ]]
}

[[ "$EUID" -ne 0 ]] || die "Do not run as root. Run ./install.sh as your normal user."
[[ -d "$ROOT/config" ]] || die "Run this script from the cloned repository."
command -v apt-get >/dev/null 2>&1 || die "This installer supports Kali/Debian systems using apt."

log "Refreshing APT metadata..."
sudo -v
sudo apt-get update

MISSING_REQUIRED=()
for pkg in "${REQUIRED[@]}"; do
  package_available "$pkg" || MISSING_REQUIRED+=("$pkg")
done
if (("${#MISSING_REQUIRED[@]}")); then
  die "Required packages have no install candidate in your configured repositories: ${MISSING_REQUIRED[*]}. No user configuration has been changed."
fi

AVAILABLE=("${REQUIRED[@]}")
MISSING_OPTIONAL=()
for pkg in "${OPTIONAL[@]}"; do
  if package_available "$pkg"; then AVAILABLE+=("$pkg"); else MISSING_OPTIONAL+=("$pkg"); fi
done
if (("${#MISSING_OPTIONAL[@]}")); then
  log "Optional packages not available; skipping: ${MISSING_OPTIONAL[*]}"
fi

log "Installing the verified desktop package set..."
sudo apt-get install -y "${AVAILABLE[@]}"

STAMP="$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR/$STAMP" "$STATE_DIR" "$CONFIG_DIR" "$WALLPAPER_DIR"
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

find "$CONFIG_DIR/hypr/scripts" -type f -name '*.sh' -exec chmod 755 {} + 2>/dev/null || true
chmod 755 "$ROOT/scripts/"*.sh 2>/dev/null || true
printf '%s\n' "$STAMP" > "$STATE_DIR/last-backup"
printf '%s\n' "$ROOT" > "$STATE_DIR/source"

log "Kali Nexus files installed."
log "Wallpaper folder: $WALLPAPER_DIR"
log "Add JPG, PNG, WEBP or JXL images there, then press Super+W."
if command -v wf-recorder >/dev/null 2>&1; then
  log "Screen recording is available: Shift+Print Screen starts/stops recording."
else
  log "wf-recorder was unavailable; screen recording can be added later with: sudo apt install wf-recorder"
fi
log "XFCE and your display manager have not been removed or replaced."
log "Log out and choose Hyprland from the session menu. Keep XFCE as fallback."
