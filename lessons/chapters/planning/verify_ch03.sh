#!/bin/bash
# Builds every code state planned for Chapter 3 (chapter_03_plan.md), and the
# mistakes it quotes.  Compiles only:  what was run on a board is in the plan.
#
#   lessons/chapters/planning/verify_ch03.sh
set -uo pipefail
cd "$(dirname "$0")/../../.."
V=tools/verify.sh
S="$(mktemp -d)"; trap 'rm -rf "$S"' EXIT
fail=0
# state NAME EXPECTED-ERROR:  the loop() comes in on stdin, below the usual top
state() {
  mkdir -p "$S/$1"
  { printf '#include <Adafruit_CircuitPlayground.h>\nint count = 0;\nvoid setup() {\n  CircuitPlayground.begin();\n}\n'; cat; } > "$S/$1/$1.ino"
  out="$("$V" build "$S/$1" 2>&1)"
  if [ -z "${2:-}" ]; then
    echo "$out" | grep -q "Sketch uses" && echo "ok    $1 builds" || { echo "FAIL  $1 should build"; echo "$out" | grep error: ; fail=1; }
  else
    echo "$out" | grep -qF -- "$2" && echo "ok    $1:  $2" || { echo "FAIL  $1 expected:  $2"; echo "$out" | grep error: ; fail=1; }
  fi
}
"$V" build examples/Lesson03_PressPlay 2>&1 | grep -q "Sketch uses" && echo "ok    the class sketch builds" || { echo "FAIL  the class sketch"; fail=1; }

state Light <<'C'
void loop() {
  if (CircuitPlayground.leftButton()) {
    CircuitPlayground.redLED(true);
  } else {
    CircuitPlayground.redLED(false);
  }
}
C
state NoParens "error: cannot convert 'Adafruit_CircuitPlayground::leftButton' from type" <<'C'
void loop() {
  if (CircuitPlayground.leftButton) {
    CircuitPlayground.redLED(true);
  }
}
C
state NoGap <<'C'
void loop() {
  if (CircuitPlayground.leftButton()) {
    CircuitPlayground.playTone(659, 300, false);
    CircuitPlayground.playTone(523, 500, false);
  }
}
C
state OnePress <<'C'
void loop() {
  if (CircuitPlayground.leftButton()) {
    CircuitPlayground.setPixelColor(count, 0, 0, 255);
    count = count + 1;
  }
}
C
state OnePressFixed <<'C'
void loop() {
  if (CircuitPlayground.leftButton()) {
    CircuitPlayground.setPixelColor(count, 0, 0, 255);
    count = count + 1;
    delay(300);
  }
  if (CircuitPlayground.rightButton()) {
    CircuitPlayground.clearPixels();
    count = 0;
  }
}
C
state SecretSwitch <<'C'
void loop() {
  if (CircuitPlayground.leftButton() && CircuitPlayground.slideSwitch()) {
    CircuitPlayground.playTone(659, 300);
    CircuitPlayground.playTone(523, 500);
  }
}
C
state BuzzIn <<'C'
void loop() {
  if (CircuitPlayground.leftButton()) {
    CircuitPlayground.setPixelColor(2, 255, 0, 0);
    CircuitPlayground.playTone(330, 300);
    delay(1500);
    CircuitPlayground.clearPixels();
  } else if (CircuitPlayground.rightButton()) {
    CircuitPlayground.setPixelColor(7, 0, 0, 255);
    CircuitPlayground.playTone(880, 300);
    delay(1500);
    CircuitPlayground.clearPixels();
  }
}
C
echo "What NoParens says:"; "$V" build "$S/NoParens" 2>&1 | grep -m2 -E "error:"  | sed 's/^.*NoParens.ino/  NoParens.ino/'
exit $fail
