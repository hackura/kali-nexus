#!/usr/bin/env bash
set -Eeuo pipefail

WALLPAPER_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Wallpapers"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
MODE_FILE="$STATE_DIR/wallpaper-mode"
SLIDESHOW_CONFIG="$STATE_DIR/slideshow.conf"
ACTION="${1:-toggle}"
mkdir -p "$WALLPAPER_DIR" "$STATE_DIR"

MODE="$(cat "$MODE_FILE" 2>/dev/null || echo manual)"
if [[ "$ACTION" == "off" || ( "$ACTION" == "toggle" && "$MODE" == "slideshow" ) ]]; then
  pkill -x hyprpaper 2>/dev/null || true
  rm -f "$SLIDESHOW_CONFIG"
  printf 'manual\n' > "$MODE_FILE"
  bash ~/.config/hypr/scripts/wallpaper-start.sh
  notify-send "Kali Nexus" "Wallpaper slideshow stopped." 2>/dev/null || true
  exit 0
fi

mapfile -d '' WALLPAPERS < <(find "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' -o -iname '*.jxl' \) -print0)
if (("${#WALLPAPERS[@]}" == 0)); then
  notify-send "Kali Nexus" "Add images to ~/Pictures/Wallpapers before starting a slideshow." 2>/dev/null || true
  thunar "$WALLPAPER_DIR" >/dev/null 2>&1 &
  exit 1
fi

pkill -x hyprpaper 2>/dev/null || true
pkill -x swaybg 2>/dev/null || true
cat > "$SLIDESHOW_CONFIG" <<EOF
splash = false
ipc = true
wallpaper {
    monitor =
    path = "$WALLPAPER_DIR"
    fit_mode = cover
    timeout = 300
    order = random-shuffle
}
EOF

hyprpaper -c "$SLIDESHOW_CONFIG" >/dev/null 2>&1 &
READY=0
for _ in {1..40}; do
  if hyprctl hyprpaper listactive >/dev/null 2>&1; then READY=1; break; fi
  sleep 0.25
done
if ((READY == 0)); then
  pkill -x hyprpaper 2>/dev/null || true
  rm -f "$SLIDESHOW_CONFIG"
  notify-send "Kali Nexus" "Hyprpaper slideshow failed to start." 2>/dev/null || true
  exit 1
fi
printf 'slideshow\n' > "$MODE_FILE"
notify-send "Kali Nexus" "Random wallpaper slideshow enabled. Changes every 5 minutes." 2>/dev/null || true
