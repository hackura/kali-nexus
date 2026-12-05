#!/usr/bin/env bash
set -Eeuo pipefail
CHOICE="$(printf '%s\n' \
  '  Applications' \
  '▧  Choose wallpaper' \
  '⟳  Random wallpaper' \
  '◌  Toggle wallpaper slideshow' \
  '◈  Change accent color' \
  '✧  Toggle glass / performance effects' \
  '⌁  Network settings' \
  '♫  Audio settings' \
  '▣  Monitor information' \
  '▧  Take screenshot' \
  '  Lock screen' \
  '↻  Reload desktop' \
  '⏻  Log out' \
  | wofi --dmenu --prompt 'KALI NEXUS // CONTROL' --width 520 --height 500)" || true
case "$CHOICE" in
  *Applications*) wofi --show drun ;;
  *"Choose wallpaper"*) bash ~/.config/hypr/scripts/wallpaper-picker.sh ;;
  *"Random wallpaper"*) bash ~/.config/hypr/scripts/wallpaper-random.sh ;;
  *"Toggle wallpaper slideshow"*) bash ~/.config/hypr/scripts/wallpaper-slideshow.sh ;;
  *"Change accent"*) bash ~/.config/hypr/scripts/accent-switcher.sh ;;
  *"Toggle glass"*) bash ~/.config/hypr/scripts/effects-toggle.sh ;;
  *Network*)
    if command -v nm-connection-editor >/dev/null 2>&1; then nm-connection-editor
    elif command -v nmcli >/dev/null 2>&1; then kitty --title "Nexus Network" --hold sh -c 'nmcli device status; read -r -p "Press Enter to close..."'
    else notify-send "Kali Nexus" "NetworkManager tools are not installed." 2>/dev/null || true; fi ;;
  *Audio*)
    if command -v pavucontrol >/dev/null 2>&1; then pavucontrol
    else kitty --title "Nexus Audio" --hold bash ~/.config/hypr/scripts/volume.sh status; fi ;;
  *Monitor*) kitty --title "Nexus Displays" --hold sh -c 'hyprctl monitors; read -r -p "Press Enter to close..."' ;;
  *Screenshot*) bash ~/.config/hypr/scripts/screenshot.sh ;;
  *Lock*) hyprlock ;;
  *Reload*) hyprctl reload ;;
  *"Log out"*) hyprctl dispatch 'hl.dsp.exit()' ;;
esac
