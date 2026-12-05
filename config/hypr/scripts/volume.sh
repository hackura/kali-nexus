#!/usr/bin/env bash
set -Eeuo pipefail
ACTION="${1:-}"
if command -v wpctl >/dev/null 2>&1; then
  case "$ACTION" in
    up) wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+ ;;
    down) wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- ;;
    mute) wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle ;;
    status) wpctl status ;;
    *) echo "Usage: volume.sh up|down|mute|status" >&2; exit 2 ;;
  esac
elif command -v pactl >/dev/null 2>&1; then
  case "$ACTION" in
    up) pactl set-sink-volume @DEFAULT_SINK@ +5% ;;
    down) pactl set-sink-volume @DEFAULT_SINK@ -5% ;;
    mute) pactl set-sink-mute @DEFAULT_SINK@ toggle ;;
    status) pactl list short sinks ;;
    *) echo "Usage: volume.sh up|down|mute|status" >&2; exit 2 ;;
  esac
else
  notify-send "Kali Nexus" "No compatible audio control utility is installed." 2>/dev/null || true
fi
