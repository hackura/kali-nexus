#!/usr/bin/env bash
set -Eeuo pipefail
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
STATE_FILE="$STATE_DIR/effects-mode"
mkdir -p "$STATE_DIR"
MODE="$(cat "$STATE_FILE" 2>/dev/null || echo glass)"

if [[ "$MODE" == "glass" ]]; then
  hyprctl eval 'hl.animation({ leaf = "global", enabled = false }); hl.animation({ leaf = "windows", enabled = false }); hl.animation({ leaf = "workspaces", enabled = false }); hl.animation({ leaf = "layers", enabled = false }); hl.animation({ leaf = "fade", enabled = false }); hl.animation({ leaf = "border", enabled = false }); hl.config({ decoration = { blur = { enabled = false }, shadow = { enabled = false } } })'
  printf 'performance\n' > "$STATE_FILE"
  notify-send "Kali Nexus" "Performance mode enabled: blur, shadows and animations disabled." 2>/dev/null || true
else
  hyprctl eval 'hl.animation({ leaf = "global", enabled = true, speed = 6, bezier = "nexus" }); hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "nexus", style = "popin 88%" }); hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "nexus", style = "slidefade 18%" }); hl.animation({ leaf = "layers", enabled = true, speed = 5, bezier = "nexus", style = "fade" }); hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "nexus" }); hl.animation({ leaf = "border", enabled = true, speed = 8, bezier = "nexus" }); hl.config({ decoration = { blur = { enabled = true, size = 4, passes = 1, new_optimizations = true, xray = true }, shadow = { enabled = true, range = 8, render_power = 2, color = "0x55000000" } } })'
  printf 'glass\n' > "$STATE_FILE"
  notify-send "Kali Nexus" "Glass mode enabled." 2>/dev/null || true
fi
