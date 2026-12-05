#!/usr/bin/env bash
set -Eeuo pipefail
SCREENSHOT_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$SCREENSHOT_DIR"
OUTPUT="$SCREENSHOT_DIR/nexus-$(date +%Y%m%d-%H%M%S).png"
GEOMETRY="$(slurp)" || exit 0
[[ -n "$GEOMETRY" ]] || exit 0
grim -g "$GEOMETRY" "$OUTPUT"
if command -v wl-copy >/dev/null 2>&1; then wl-copy --type image/png < "$OUTPUT"; fi
notify-send "Kali Nexus" "Screenshot saved to $OUTPUT" 2>/dev/null || true
