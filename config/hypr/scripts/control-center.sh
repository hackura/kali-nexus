#!/usr/bin/env bash
set -euo pipefail
CHOICE="$(printf '%s\n' '󰍜  Applications' '󰖟  Network settings' '󰕾  Audio settings' '󰍹  Monitor information' '󰌾  Lock screen' '󰑐  Reload desktop' '󰗼  Log out' | wofi --dmenu --prompt 'NEXUS CONTROL' --width 360 --height 340)"
case "$CHOICE" in
  *Applications*) wofi --show drun ;;
  *Network*) if command -v nm-connection-editor >/dev/null; then nm-connection-editor; else kitty --title "Network status" --hold sh -c 'nmcli device status; read -r -p "Press Enter to close..."'; fi ;;
  *Audio*) if command -v pavucontrol >/dev/null; then pavucontrol; else kitty --title "Audio status" --hold sh -c 'wpctl status; read -r -p "Press Enter to close..."'; fi ;;
  *Monitor*) kitty --title "Nexus Monitor Info" --hold sh -c 'hyprctl monitors; read -r -p "Press Enter to close..."' ;;
  *Lock*) hyprlock ;;
  *Reload*) hyprctl reload ;;
  *"Log out"*) hyprctl dispatch exit ;;
esac
