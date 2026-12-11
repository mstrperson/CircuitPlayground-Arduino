#!/bin/bash
# Points the Arduino IDE at native Apple Silicon tools for the Circuit Playground
# Classic, so it builds and uploads without Rosetta.  COURSE_PLAN.md, section 1.
#
#   tools/native_toolchain.sh          install, then write the overrides
#   tools/native_toolchain.sh undo     remove the overrides (the tools stay)
#
# Arduino's own avr-gcc and avrdude are Intel-only, and so is the ctags that
# Arduino IDE 2.3.11 pins.  This swaps in:
#   avr-gcc 9.5.0   Homebrew, osx-cross/avr tap (avr-gcc@9)
#   avrdude 8.3     Homebrew core
#   ctags 5.8-arduino12   Arduino's own arm64 build, from downloads.arduino.cc
#
# The overrides are platform.local.txt files inside each installed version of
# arduino:avr and adafruit:avr.  A core update makes a new version folder
# without one, so run this again after any core update.
set -euo pipefail

A="$HOME/Library/Arduino15/packages"
BREW=/opt/homebrew
CTAGS_DIR="$A/builtin/tools/ctags/5.8-arduino12"
CTAGS_URL=https://downloads.arduino.cc/tools/ctags/ctags-5.8-arduino12-darwin_arm64.tar.gz
CTAGS_SHA=bd6c405d7aff6e9af936563869558b701dfc140385551ad88ac21d8640248145

cores() {
  ls -d "$A"/arduino/hardware/avr/*/ "$A"/adafruit/hardware/avr/*/ 2>/dev/null
}

if [ "${1:-}" = undo ]; then
  for d in $(cores); do rm -f "$d/platform.local.txt" && echo "removed $d/platform.local.txt"; done
  exit 0
fi

# 1.  avr-gcc and avrdude.  Bottles pour only with the Command Line Tools
#     installed;  without them Homebrew builds GCC from source, which is slow.
"$BREW/bin/brew" tap osx-cross/avr
"$BREW/bin/brew" trust --formula osx-cross/avr/avr-gcc@9
"$BREW/bin/brew" trust --formula osx-cross/avr/avr-binutils
"$BREW/bin/brew" install osx-cross/avr/avr-gcc@9 avrdude

# 2.  ctags
if [ ! -x "$CTAGS_DIR/ctags" ]; then
  TMP="$(mktemp -d)"
  curl -fsSL -o "$TMP/ctags.tgz" "$CTAGS_URL"
  echo "$CTAGS_SHA  $TMP/ctags.tgz" | shasum -a 256 -c -
  tar -xzf "$TMP/ctags.tgz" -C "$TMP"
  mkdir -p "$CTAGS_DIR"
  cp "$TMP/darwin_arm64/ctags" "$CTAGS_DIR/ctags"
  chmod +x "$CTAGS_DIR/ctags"
  rm -rf "$TMP"
fi

# 3.  The overrides
for d in $(cores); do
  cat > "$d/platform.local.txt" <<EOF
# Native Apple Silicon tools, in place of Arduino's Intel-only ones.
# Written by CircuitPlayground-Arduino/tools/native_toolchain.sh.
compiler.path=$BREW/bin/
tools.avrdude.path=$BREW
tools.avrdude.cmd.path=$BREW/bin/avrdude
tools.avrdude.config.path=$BREW/etc/avrdude.conf
tools.ctags.path=$CTAGS_DIR
tools.ctags.cmd.path=$CTAGS_DIR/ctags
EOF
  echo "wrote $d/platform.local.txt"
done
