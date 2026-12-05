#!/usr/bin/env bash
set -Eeuo pipefail
WALLPAPER_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Wallpapers"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
CURRENT_FILE="$STATE_DIR/current-wallpaper"
mkdir -p "$WALLPAPER_DIR" "$STATE_DIR"
mapfile -d '' WALLPAPERS < <(find "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' -o -iname '*.jxl' \) -print0 | sort -z)

if (("${#WALLPAPERS[@]}" == 0)); then
  pkill -x hyprpaper 2>/dev/null || true
  swaybg -c '#080d18' >/dev/null 2>&1 &
  exit 0
fi

if [[ "$(cat "$STATE_DIR/wallpaper-mode" 2>/dev/null || echo manual)" == "slideshow" ]]; then
  exec bash ~/.config/hypr/scripts/wallpaper-slideshow.sh on
fi

pkill -x swaybg 2>/dev/null || true
if ! pgrep -x hyprpaper >/dev/null 2>&1; then hyprpaper >/dev/null 2>&1 & fi
READY=0
for _ in {1..30}; do
  if hyprctl hyprpaper listactive >/dev/null 2>&1; then READY=1; break; fi
  sleep 0.2
done
if ((READY == 0)); then echo "Kali Nexus: hyprpaper did not become ready." >&2; exit 1; fi
SELECTED=""
if [[ -f "$CURRENT_FILE" ]]; then read -r SELECTED < "$CURRENT_FILE" || true; fi
if [[ -z "$SELECTED" || ! -f "$SELECTED" ]]; then SELECTED="${WALLPAPERS[0]}"; fi
hyprctl hyprpaper wallpaper ",${SELECTED},cover"
printf '%s\n' "$SELECTED" > "$CURRENT_FILE"
