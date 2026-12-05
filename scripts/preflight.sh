#!/usr/bin/env bash
set -u

REQUIRED=(hyprland hyprland-guiutils waybar wofi kitty hyprlock hypridle mako-notifier hyprpaper swaybg thunar xdg-utils grim slurp wl-clipboard)
OPTIONAL=(wf-recorder pulseaudio-utils libnotify-bin xdg-desktop-portal-hyprland pavucontrol brightnessctl playerctl network-manager-gnome hyprpolkitagent xwayland xdg-desktop-portal xdg-desktop-portal-gtk fonts-jetbrains-mono fonts-font-awesome fonts-noto-core fonts-noto-color-emoji)

candidate() {
  apt-cache policy "$1" 2>/dev/null | awk '/Candidate:/ {print $2; exit}'
}

printf 'Kali Nexus package preflight\n'
printf 'No packages will be installed and no configuration will be changed.\n\n'
missing=0

printf 'Required packages:\n'
for pkg in "${REQUIRED[@]}"; do
  version="$(candidate "$pkg")"
  if [[ -n "$version" && "$version" != "(none)" ]]; then
    printf '[OK]      %-28s %s\n' "$pkg" "$version"
  else
    printf '[MISSING] %s\n' "$pkg"
    missing=1
  fi
done

printf '\nOptional packages:\n'
for pkg in "${OPTIONAL[@]}"; do
  version="$(candidate "$pkg")"
  if [[ -n "$version" && "$version" != "(none)" ]]; then
    printf '[AVAILABLE] %-26s %s\n' "$pkg" "$version"
  else
    printf '[SKIP]      %s\n' "$pkg"
  fi
done

if ((missing)); then
  printf '\nAt least one required package has no candidate. Do not run install.sh yet.\n' >&2
  exit 1
fi
printf '\nAll required packages have candidates.\n'
