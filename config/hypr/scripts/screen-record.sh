#!/usr/bin/env bash
set -Eeuo pipefail

VIDEO_DIR="${XDG_VIDEOS_DIR:-$HOME/Videos}/Screen-recordings"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/kali-nexus"
PID_FILE="$STATE_DIR/screen-recorder.pid"
LOG_FILE="$STATE_DIR/screen-recorder.log"

notify() {
  if command -v notify-send >/dev/null 2>&1; then
    notify-send "Kali Nexus" "$1" 2>/dev/null || true
  fi
}

mkdir -p "$VIDEO_DIR" "$STATE_DIR"

# Press the shortcut again to stop the active recording cleanly.
if [[ -s "$PID_FILE" ]]; then
  PID="$(cat "$PID_FILE")"
  if [[ "$PID" =~ ^[0-9]+$ ]] && kill -0 "$PID" 2>/dev/null; then
    kill -INT "$PID"
    rm -f "$PID_FILE"
    notify "Recording stopped. Video saved in $VIDEO_DIR"
    exit 0
  fi
  rm -f "$PID_FILE"
fi

if ! command -v wf-recorder >/dev/null 2>&1; then
  notify "Screen recording needs wf-recorder. Install it with: sudo apt install wf-recorder"
  exit 1
fi

GEOMETRY="$(slurp)" || exit 0
[[ -n "$GEOMETRY" ]] || exit 0

OUTPUT="$VIDEO_DIR/nexus-recording-$(date +%Y%m%d-%H%M%S).mp4"
nohup wf-recorder -g "$GEOMETRY" -f "$OUTPUT" </dev/null >>"$LOG_FILE" 2>&1 &
PID=$!
printf '%s\n' "$PID" > "$PID_FILE"
sleep 0.3
if ! kill -0 "$PID" 2>/dev/null; then
  rm -f "$PID_FILE"
  notify "Recorder failed to start. Check $LOG_FILE"
  exit 1
fi
notify "Recording started. Press Shift + Print Screen again to stop."
