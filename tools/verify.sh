#!/bin/bash
# Compile-check, upload, and read back a Circuit Playground sketch, with the
# arduino-cli bundled inside the Arduino IDE, so it's the compiler students run.
#
#   tools/verify.sh build  <sketch-folder>
#   tools/verify.sh upload <sketch-folder>          (board plugged in)
#   tools/verify.sh serial [seconds]                (prints the Serial Monitor)
#
# Set FQBN to change the board.  Default:  the Circuit Playground Classic.
set -euo pipefail

CLI="${ARDUINO_CLI:-/Applications/Arduino IDE.app/Contents/Resources/app/lib/backend/resources/arduino-cli}"
FQBN="${FQBN:-adafruit:avr:circuitplay32u4cat}"

port() {
  "$CLI" board list | awk '/Circuit Playground/ {print $1; exit}'
}

case "${1:-}" in
  build)
    "$CLI" compile --fqbn "$FQBN" "$2"
    ;;
  upload)
    P="$(port)"
    [ -n "$P" ] || { echo "No Circuit Playground found.  Is it plugged in with a data cable?" >&2; exit 1; }
    "$CLI" compile --fqbn "$FQBN" --upload --port "$P" "$2"
    ;;
  serial)
    P="$(port)"
    [ -n "$P" ] || { echo "No Circuit Playground found." >&2; exit 1; }
    "$CLI" monitor --port "$P" --config baudrate=9600 &
    MON=$!
    sleep "${2:-5}"
    kill "$MON"
    ;;
  *)
    sed -n '2,9p' "$0"
    exit 1
    ;;
esac
