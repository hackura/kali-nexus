#!/usr/bin/env bash
set -Eeuo pipefail
WALLPAPER_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Wallpapers"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
if [[ "$(cat "$STATE_DIR/wallpaper-mode" 2>/dev/null || echo manual)" == "slideshow" ]]; then bash ~/.config/hypr/scripts/wallpaper-slideshow.sh off; fi
mkdir -p "$WALLPAPER_DIR"
mapfile -d '' WALLPAPERS < <(find "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' -o -iname '*.jxl' \) -print0 | sort -z)
if (("${#WALLPAPERS[@]}" == 0)); then
  notify-send "Kali Nexus" "Add wallpapers to ~/Pictures/Wallpapers, then reopen this picker." 2>/dev/null || true
  thunar "$WALLPAPER_DIR" >/dev/null 2>&1 &
  exit 0
fi
LABELS=()
for file in "${WALLPAPERS[@]}"; do LABELS+=("$(basename "$file")"); done
PICK="$(printf '%s\n' "${LABELS[@]}" | wofi --dmenu --prompt 'NEXUS // WALLPAPER' --width 560 --height 420)" || true
[[ -n "$PICK" ]] || exit 0
SELECTED=""
for index in "${!LABELS[@]}"; do
  if [[ "${LABELS[$index]}" == "$PICK" ]]; then SELECTED="${WALLPAPERS[$index]}"; break; fi
done
[[ -n "$SELECTED" ]] || exit 0
pkill -x swaybg 2>/dev/null || true
if ! pgrep -x hyprpaper >/dev/null 2>&1; then hyprpaper >/dev/null 2>&1 & fi
for _ in {1..30}; do hyprctl hyprpaper listactive >/dev/null 2>&1 && break; sleep 0.2; done
hyprctl hyprpaper wallpaper ",${SELECTED},cover"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
mkdir -p "$STATE_DIR"
printf '%s\n' "$SELECTED" > "$STATE_DIR/current-wallpaper"
notify-send "Kali Nexus" "Wallpaper changed: $(basename "$SELECTED")" 2>/dev/null || true
