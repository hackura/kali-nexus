#!/usr/bin/env bash
set -euo pipefail
CHOICE="$(printf '%s\n' '󰍜  Applications' '󰖟  Network settings' '󰕾  Audio settings' '󰍹  Display settings' '󰌾  Lock screen' '󰑐  Reload desktop' '󰗼  Log out' | wofi --dmenu --prompt 'NEXUS CONTROL' --width 360 --height 340)"
case "$CHOICE" in
  *Applications*) wofi --show drun ;;
  *Network*) nm-connection-editor ;;
  *Audio*) pavucontrol ;;
  *Display*) hyprctl dispatch dpms toggle ;;
  *Lock*) hyprlock ;;
  *Reload*) hyprctl reload ;;
  *"Log out"*) hyprctl dispatch exit ;;
esac
