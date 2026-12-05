#!/usr/bin/env bash
set -u
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
WALLPAPER_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Wallpapers"
printf 'Kali Nexus system check\n'
printf 'Kernel: %s\n' "$(uname -r 2>/dev/null || echo unknown)"
printf 'Session: %s\n' "${XDG_SESSION_TYPE:-not in a graphical session}"
printf 'Hyprland config: %s\n' "$CONFIG_DIR/hypr/hyprland.lua"
printf '\nRequired commands:\n'
for cmd in Hyprland hyprctl waybar wofi kitty hyprlock hypridle mako hyprpaper swaybg thunar grim slurp wl-copy; do
  if command -v "$cmd" >/dev/null 2>&1; then printf '[OK]      %s\n' "$cmd"; else printf '[MISSING] %s\n' "$cmd"; fi
done
printf '\nHyprland GUI utilities package:\n'
if dpkg-query -W -f='${Status}' hyprland-guiutils 2>/dev/null | grep -q 'install ok installed'; then
  echo '[OK]      hyprland-guiutils package installed'
else
  echo '[MISSING] hyprland-guiutils package'
fi
printf '\nOptional commands:\n'
for cmd in pavucontrol brightnessctl playerctl nm-connection-editor hyprpolkitagent wpctl pactl; do
  if command -v "$cmd" >/dev/null 2>&1; then printf '[OK]       %s\n' "$cmd"; else printf '[OPTIONAL] %s\n' "$cmd"; fi
done
if [[ -f "$CONFIG_DIR/hypr/hyprland.lua" ]]; then
  echo "[OK]      Lua compositor config exists"
  if command -v luac >/dev/null 2>&1; then
    luac -p "$CONFIG_DIR/hypr/hyprland.lua" && echo "[OK]      Lua syntax check passed" || echo "[ERROR]   Lua syntax check failed"
  else
    echo "[SKIP]    luac is not installed; Lua syntax was not checked locally"
  fi
else
  echo "[ERROR]   Missing hyprland.lua"
fi
if [[ -d "$WALLPAPER_DIR" ]]; then echo "[OK]      Wallpaper directory exists: $WALLPAPER_DIR"; else echo "[INFO]    Wallpaper directory is created on first launch"; fi
if [[ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]] && command -v hyprctl >/dev/null 2>&1; then
  echo
  echo "Live Hyprland config errors:"
  hyprctl configerrors 2>/dev/null || true
fi
