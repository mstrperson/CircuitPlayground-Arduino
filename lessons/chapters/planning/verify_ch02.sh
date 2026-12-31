#!/bin/bash
# Rebuilds every code state in Chapter 2, checks the quoted error, and prints the
# two tables the chapter takes from the library's own code:  what begin()'s
# brightness does to a color number (2.3), and gamma8() (2.10).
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

# The paths, 2.6
perl -ne 'print unless /setPixelColor/' "$D1" | perl -0pe 's/void loop\(\) \{\n\}/void loop() {\n  hop(0);\n  hop(7);\n}\n\nvoid hop(int pixel) {\n  CircuitPlayground.setPixelColor(pixel, 0, 0, 255);\n  delay(200);\n  CircuitPlayground.setPixelColor(pixel, 0, 0, 0);\n}/' | state Hop
grep -q 'void hop' "$S/Hop/Hop.ino" || { echo "FAIL  Hop wasn't built from the listing"; fail=1; }
expect Hop ""
grep -v setBrightness "$D1" | perl -pe 's/(  CircuitPlayground.setPixelColor\(4, 10, 10, 10\);.*\n)/$1  CircuitPlayground.setPixelColor(5, 13, 0, 0);\n  CircuitPlayground.setPixelColor(6, 24, 0, 0);\n/' | state TwoNumbers; expect TwoNumbers ""

# The paths, 2.11
ALARM='  if (red > green && red > blue) {\n    CircuitPlayground.redLED(true);\n  } else {\n    CircuitPlayground.redLED(false);\n  }\n'
perl -pe "s/^(  delay\(1000\);)/$ALARM\$1/" "$D2" | state RedAlarm;                               expect RedAlarm ""
sed 's/red > green \&\& red > blue/red > green + 20/' "$S/RedAlarm/RedAlarm.ino" | state Pickier;   expect Pickier ""
grep -q 'red > green + 20' "$S/Pickier/Pickier.ino" || { echo "FAIL  Pickier wasn't changed"; fail=1; }
sed 's/(6, red, green, blue)/(6, blue, green, red)/' "$D2" | state Trade;                        expect Trade ""
sed 's/(6, red, green, blue)/(6, 255 - red, 255 - green, 255 - blue)/' "$D2" | state Opposite;   expect Opposite ""
for s in Trade Opposite; do cmp -s "$D2" "$S/$s/$s.ino" && { echo "FAIL  $s wasn't changed"; fail=1; }; done

# The tables, from the library's source
python3 -I - "$LIB/Adafruit_Circuit_Playground.h" "$LIB/utility/Adafruit_CPlay_NeoPixel.h" <<'PY'
import re, sys
h = open(sys.argv[1]).read()
b = int(re.search(r'bool begin\(uint8_t brightness = (\d+)\)', h).group(1))
print(f"begin() brightness {b}:  " + ", ".join(f"{c}->{(c*(b+1))>>8}" for c in (255,150,128,80,37,36,25,24,13,12,10)))
t = open(sys.argv[2]).read()
g = [int(x, 0) for x in re.findall(r'0x[0-9A-Fa-f]+|\d+', re.search(r'_NeoPixelGammaTable\[256\][^{]*\{(.*?)\}', t, re.S).group(1))]
print("gamma8:  " + ", ".join(f"{c}->{g[c]}" for c in (255,192,128,64,32)))
PY
exit $fail
