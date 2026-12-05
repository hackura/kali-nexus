#!/usr/bin/env bash
set -Eeuo pipefail
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
CHOICE="$(printf '%s\n' 'Cyan / Ice' 'Violet / Neon' 'Emerald / Matrix' 'Amber / Solar' | wofi --dmenu --prompt 'NEXUS // ACCENT COLOR' --width 360 --height 260)" || true
[[ -n "$CHOICE" ]] || exit 0

case "$CHOICE" in
  'Cyan / Ice') HEX='55e6ff'; CSS='#55e6ff' ;;
  'Violet / Neon') HEX='a78bfa'; CSS='#a78bfa' ;;
  'Emerald / Matrix') HEX='86efac'; CSS='#86efac' ;;
  'Amber / Solar') HEX='fbbf24'; CSS='#fbbf24' ;;
  *) exit 0 ;;
esac

for stylesheet in "$CONFIG_DIR/waybar/style.css" "$CONFIG_DIR/waybar/dock.css"; do
  if [[ -f "$stylesheet" ]]; then
    sed -i -E "s|^@define-color nexus-accent .+;|@define-color nexus-accent ${CSS};|" "$stylesheet"
  fi
done

LUA="$CONFIG_DIR/hypr/hyprland.lua"
if [[ -f "$LUA" ]]; then
  sed -i -E "s|active_border = \"0xff[[:xdigit:]]{6}\"|active_border = \"0xff${HEX}\"|" "$LUA"
fi

hyprctl reload >/dev/null 2>&1 || true
pkill -x waybar 2>/dev/null || true
waybar >/dev/null 2>&1 &
waybar -c "$CONFIG_DIR/waybar/dock.jsonc" -s "$CONFIG_DIR/waybar/dock.css" >/dev/null 2>&1 &
notify-send "Kali Nexus" "Accent changed to $CHOICE." 2>/dev/null || true
