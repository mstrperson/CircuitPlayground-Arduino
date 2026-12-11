#!/bin/bash
# Rebuilds every code state in Chapter 2, checks the quoted error, and prints the
# two tables the chapter takes from the library's own code:  what begin()'s
# brightness does to a color number (2.2), and gamma8() (Step 7).
# Compiles only:  what the board does is checked by hand (chapter_02_plan.md, 5).
#
#   lessons/chapters/planning/verify_ch02.sh
set -uo pipefail
cd "$(dirname "$0")/../../.."
V=tools/verify.sh
S="$(mktemp -d)"; trap 'rm -rf "$S"' EXIT
D1=examples/Lesson02_ColorIsWeird/Lesson02_ColorIsWeird.ino
D2=examples/Lesson02_ColorSensor/Lesson02_ColorSensor.ino
LIB="$HOME/Documents/Arduino/libraries/Adafruit_Circuit_Playground"
fail=0
state() { mkdir -p "$S/$1"; cat > "$S/$1/$1.ino"; }
expect() {
  out="$("$V" build "$S/$1" 2>&1)"
  if [ -z "$2" ]; then
    echo "$out" | grep -q "Sketch uses" && echo "ok    $1 builds" || { echo "FAIL  $1 should build"; fail=1; }
  else
    echo "$out" | grep -qF -- "$2" && echo "ok    $1:  $2" || { echo "FAIL  $1 expected:  $2"; fail=1; }
  fi
}

# Day 1
grep -vE 'setBrightness|setPixelColor\([1-4],' "$D1" | state Starter;  expect Starter ""
grep -v setBrightness "$D1" | state SideBySide;                                                  expect SideBySide ""
state Final < "$D1";                                                                             expect Final ""
perl -pe 's/^(  CircuitPlayground.setBrightness\(255\);.*\n)//; s/(  CircuitPlayground.setPixelColor\(4, 10, 10, 10\);.*\n)/$1  CircuitPlayground.setBrightness(255);\n/' "$D1" | state BrightLast; expect BrightLast ""
perl -pe 's/(  CircuitPlayground.setPixelColor\(4, 10, 10, 10\);.*\n)/$1  CircuitPlayground.setPixelColor(5, 255, 0, 0);\n  CircuitPlayground.setPixelColor(6, 128, 0, 0);\n  CircuitPlayground.setPixelColor(7, 64, 0, 0);\n  CircuitPlayground.setPixelColor(8, 32, 0, 0);\n/; s/1, 255, 255, 0/1, 255, 255, 255/' "$D1" | state Uneven; expect Uneven ""

# Day 2
grep -v gamma8 "$D2" | state Sensor;                                                             expect Sensor ""
sed 's/uint8_t red, green, blue;/int red, green, blue;/' "$D2" | state IntBoxes;                 expect IntBoxes "error: cannot bind non-const lvalue reference of type 'uint8_t&'"
state Gamma < "$D2";                                                                             expect Gamma ""

# The tables, from the library's source
python3 -I - "$LIB/Adafruit_Circuit_Playground.h" "$LIB/utility/Adafruit_CPlay_NeoPixel.h" <<'PY'
import re, sys
h = open(sys.argv[1]).read()
b = int(re.search(r'bool begin\(uint8_t brightness = (\d+)\)', h).group(1))
print(f"begin() brightness {b}:  " + ", ".join(f"{c}->{(c*(b+1))>>8}" for c in (255,150,128,80,13,12,10)))
t = open(sys.argv[2]).read()
g = [int(x, 0) for x in re.findall(r'0x[0-9A-Fa-f]+|\d+', re.search(r'_NeoPixelGammaTable\[256\][^{]*\{(.*?)\}', t, re.S).group(1))]
print("gamma8:  " + ", ".join(f"{c}->{g[c]}" for c in (255,192,128,64,32)))
PY
exit $fail
