#!/usr/bin/env bash
set -Eeuo pipefail
DIRECTION="${1:-}"
if ! command -v brightnessctl >/dev/null 2>&1; then
  notify-send "Kali Nexus" "Install brightnessctl to use brightness keys." 2>/dev/null || true
  exit 0
fi
case "$DIRECTION" in
  up) brightnessctl set 5%+ ;;
  down) brightnessctl set 5%- ;;
  *) echo "Usage: brightness.sh up|down" >&2; exit 2 ;;
esac
