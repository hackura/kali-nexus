#!/usr/bin/env bash
set -Eeuo pipefail
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
STATE_FILE="$STATE_DIR/effects-mode"
mkdir -p "$STATE_DIR"
MODE="$(cat "$STATE_FILE" 2>/dev/null || echo glass)"
if [[ "$MODE" == "glass" ]]; then
  hyprctl eval 'hl.config({ animations = { enabled = false }, decoration = { blur = { enabled = false } } })'
  printf 'performance\\n' > "$STATE_FILE"
  notify-send "Kali Nexus" "Performance mode enabled: blur and animations reduced." 2>/dev/null || true
else
  hyprctl eval 'hl.config({ animations = { enabled = true }, decoration = { blur = { enabled = true, size = 4, passes = 1, new_optimizations = true, xray = true } } })'
  printf 'glass\\n' > "$STATE_FILE"
  notify-send "Kali Nexus" "Glass mode enabled." 2>/dev/null || true
fi
