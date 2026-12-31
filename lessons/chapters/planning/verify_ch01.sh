#!/bin/bash
# Rebuilds every code state in Chapter 1 and checks each quoted error message.
# Compiles only:  what the board does is checked by hand (chapter_01_plan.md, 5).
#
#   lessons/chapters/planning/verify_ch01.sh
set -uo pipefail
cd "$(dirname "$0")/../../.."
V=tools/verify.sh
S="$(mktemp -d)"; trap 'rm -rf "$S"' EXIT
SRC=examples/Lesson01_HelloBoard/Lesson01_HelloBoard.ino
fail=0

state() {   # state NAME  -> sketch folder from stdin
  mkdir -p "$S/$1"; cat > "$S/$1/$1.ino"
}
expect() {  # expect NAME PATTERN  (PATTERN "" means it must build)
  out="$("$V" build "$S/$1" 2>&1)"
  if [ -z "$2" ]; then
    echo "$out" | grep -q "Sketch uses" && echo "ok    $1 builds" || { echo "FAIL  $1 should build"; fail=1; }
  else
    echo "$out" | grep -qF -- "$2" && echo "ok    $1:  $2" || { echo "FAIL  $1 expected:  $2"; echo "$out" | grep error; fail=1; }
  fi
}

state Starter < "$SRC";                                                         expect Starter ""
grep -v '#include' "$SRC" | state NoInclude;                                    expect NoInclude "error: 'CircuitPlayground' was not declared in this scope"
perl -0pe 's/redLED\(true\)/redled(true)/' "$SRC" | state LowerLed;              expect LowerLed "error: 'class Adafruit_CircuitPlayground' has no member named 'redled'"
perl -0pe 's/delay\(500\);  /delay(500)   /' "$SRC" | state NoSemi;              expect NoSemi "error: expected ';' before 'CircuitPlayground'"
perl -0pe 's/(begin\(\);\n)\}\n\nvoid loop\(\) \{\n((?:.*\n){4})\}/$1$2}\n\nvoid loop() {\n}/' "$SRC" | state Once
grep -q 'void loop() {$' "$S/Once/Once.ino" && [ "$(grep -c redLED "$S/Once/Once.ino")" = 2 ];  expect Once ""
sed 's/delay(500)/delay(5)/' "$SRC" | state Fast;                                expect Fast ""
perl -0pe 's/(redLED\(false\);.*\n)  delay\(500\);.*\n/$1/' "$SRC" | state NoSecondDelay; expect NoSecondDelay ""
# 1.6, Send a message:  dot(), and a dash() a student might write
{ sed '/^void loop/,$d' "$SRC"; cat <<'INO'; } | state Morse
void loop() {
  dot(); dot(); dot();
  dash(); dash(); dash();
  dot(); dot(); dot();
  delay(1000);
}

INO
CH=lessons/chapters/chapter_01_hello_board.md
sed -n '/^> void dot() {/,/^> }/p' "$CH" | sed 's/^> //' > "$S/dot.txt"
[ -s "$S/dot.txt" ] || { echo "FAIL  no dot() in the chapter"; fail=1; }
{ cat "$S/dot.txt"; perl -0pe 's/dot\(\)/dash()/; s/200/600/' "$S/dot.txt"; } >> "$S/Morse/Morse.ino"
expect Morse ""
exit $fail
