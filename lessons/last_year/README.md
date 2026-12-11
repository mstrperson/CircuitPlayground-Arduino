# Last Year's Circuit Playground Lessons

Two slide decks from the 2025-26 class, which Jason didn't finish building out.
They're the raw material for this year's lessons.  The decks live in Jason's
Google Drive (folder `11NAaWXVb5LSoyaOA43C-HOvwiThqCqGp`), but from here on the
work happens here:  this file holds what's in them.

The slides' text came through, and their code didn't:  it's in screenshots.  So
the sketches in this folder are **rebuilt from the slide text** and from
Adafruit's examples, which the color deck follows step for step.  Check them
against the screenshots before any of them goes in a lesson.  All three were
built with `tools/verify.sh build` on 2026-12-11, and none has been run on a
board yet.

---

## 2)  Color Sensing with Circuit Playground

Created 2026-02-18, four slides.  Its order:

1. A new sketch.  The `#include` at the top, and `CircuitPlayground.begin()` in
   `setup()`.
2. In `loop()`:  clear all the pixels, declare a variable for each color, and
   read the color sensor into them.
3. Set all ten pixels to that color with a `for` loop:  *"a messy looking
   construction, so be really careful to type all the letters correctly!"*
4. Add the gamma correction in the middle, to make the colors look better.  Then
   the questions:  *"Is it very good?  Are there some things it can see well?
   Things it can't?"*

It's Adafruit's `color_sense` example (`Adafruit_Circuit_Playground/examples/color_sense`)
without the button:  it reads all the time instead of on a press.

**Rebuilt:**  [`ColorSense/ColorSense.ino`](ColorSense/ColorSense.ino).  Builds.

**Found while building:**  the variables have to be `uint8_t`.  Students know
`int` from Processing, and `int red, green, blue;` stops the build with this
([`ColorSenseInt/`](ColorSenseInt/)):

```
ColorSenseInt.ino:10:32: error: cannot bind non-const lvalue reference of type 'uint8_t&' {aka 'unsigned char&'} to an rvalue of type 'uint8_t' {aka 'unsigned char'}
Adafruit_Circuit_Playground.h:241:28: note:   initializing argument 1 of 'void Adafruit_CircuitPlayground::senseColor(uint8_t&, uint8_t&, uint8_t&)'
```

That's GCC 9, the native compiler.  The lab Macs' GCC 7 may word it differently.

**For the lesson, and for Sparky:**

- How it works is the electronics:  `senseColor()` shines pixel #1 red, then
  green, then blue, and the light sensor measures how much of each bounces back.
  The sensor is the eye printed beside pixel #1, so things have to be held
  right up to it.
- That's why the deck clears the pixels first:  light from the other pixels would
  bounce back too.
- What it can't see well, to be found on a real board:  likely dark things,
  shiny things, and anything held too far away.  Check on a board before a
  lesson says so.
- This year it's Lesson 2's second meeting, with color, the way Jason
  taught it:  read a color, then reproduce it on a different pixel.
- The `for` loop is a problem for the core bar.  In the Processing quarter,
  `for` moved to a bonus lesson as *"a step too far"* for every sixth grader.
  The board has exactly ten pixels in a ring, though, which is what `for` is
  for.  See `COURSE_PLAN.md`, section 9.

---

## 4)  Capacitive Touch Input

Created 2026-03-09, last edited 2026-05-04, twelve slides.  There's a screen
recording beside it in Drive, `Capacitive Touch Readings.mov`.  Its order:

1. The goal:  turn the board into a touch instrument.  Read a touch sensor, see
   the numbers in the Serial Monitor, choose a threshold, and use it to trigger
   code.  The end product is a touch-activated sound board.
2. What capacitive touch is:  your finger changes the capacitance, the board
   turns it into a number.  Small number, nothing touching;  large number, a
   finger.  *"Your code will decide what number counts as a touch."*
3. The Classic's pads:  0, 1, 2, 3, 6, 9, 10, 12.  The example tests one pad,
   marked in pink on the slide.
4. Experiments, with observations written down:  no touch, a light touch, a
   firm touch, two fingers.
5. Why the numbers change from day to day:  temperature, humidity, how damp
   your skin is, metal nearby.
6. Choosing a threshold.  Touching jumps to several thousand, and not touching
   is near zero, so about 1000.  The variable goes **outside** `loop()`.
7. Above the threshold, play a tone.  Then two pads, two notes.
8. Extend it, with five notes:  C 262, D 294, E 330, F 349, G 392.
9. *"If you would like to experiment with attaching different touch things to
   the Circuit Playground, we can get out some of those materials as well."*

**Rebuilt:**  [`TouchTone/TouchTone.ino`](TouchTone/TouchTone.ino), with pads #3
and #2 standing in for the pink one.  Builds.

**For the lesson:**

- It's this year's Lesson 5, Day 1, almost as it stands.  Day 2 is music
  notes named with `#define`.
- The variable outside `loop()` is Processing's field, which students already
  know.
- `playTone()` stops everything until the note ends, so holding a pad plays the
  note over and over, with a gap.  Worth checking on a board:  it may be a
  discovery to set up.
- *"Those materials"* means there's something to clip to the pads.  See
  `COURSE_PLAN.md`, section 9.
