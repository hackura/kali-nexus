#!/usr/bin/env bash
set -u
printf 'Kali Nexus system check\n\n'
for cmd in Hyprland waybar wofi kitty hyprlock hypridle mako swaybg grim slurp wl-copy; do
  if command -v "$cmd" >/dev/null 2>&1; then printf '[OK] %s\n' "$cmd"; else printf '[MISSING] %s\n' "$cmd"; fi
done
printf '\nSession type: %s\n' "\${XDG_SESSION_TYPE:-unknown}"
printf 'Config directory: %s\n' "\${XDG_CONFIG_HOME:-$HOME/.config}"
