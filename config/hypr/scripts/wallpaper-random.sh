#!/usr/bin/env bash
set -Eeuo pipefail
WALLPAPER_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Wallpapers"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
if [[ "$(cat "$STATE_DIR/wallpaper-mode" 2>/dev/null || echo manual)" == "slideshow" ]]; then bash ~/.config/hypr/scripts/wallpaper-slideshow.sh off; fi
mkdir -p "$WALLPAPER_DIR"
mapfile -d '' WALLPAPERS < <(find "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' -o -iname '*.jxl' \) -print0)
if (("${#WALLPAPERS[@]}" == 0)); then
  notify-send "Kali Nexus" "No wallpapers found in ~/Pictures/Wallpapers." 2>/dev/null || true
  exit 1
fi
CURRENT="$(cat "${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus/current-wallpaper" 2>/dev/null || true)"
CANDIDATES=()
for file in "${WALLPAPERS[@]}"; do
  if [[ "$file" != "$CURRENT" || "${#WALLPAPERS[@]}" -eq 1 ]]; then CANDIDATES+=("$file"); fi
done
SELECTED="$(printf '%s\n' "${CANDIDATES[@]}" | shuf -n 1)"
pkill -x swaybg 2>/dev/null || true
if ! pgrep -x hyprpaper >/dev/null 2>&1; then hyprpaper >/dev/null 2>&1 & fi
for _ in {1..30}; do hyprctl hyprpaper listactive >/dev/null 2>&1 && break; sleep 0.2; done
hyprctl hyprpaper wallpaper ",${SELECTED},cover"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
mkdir -p "$STATE_DIR"
printf '%s\n' "$SELECTED" > "$STATE_DIR/current-wallpaper"
notify-send "Kali Nexus" "Random wallpaper applied." 2>/dev/null || true
