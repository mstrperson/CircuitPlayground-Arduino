# Chapter 1 - Hello, Board!

*Your program leaves the laptop and runs on something you can hold.*

---

Last quarter, everything you built lived in a window on your screen.  Close the
laptop, and your character went with it.

This quarter your program runs on a **Circuit Playground**, a small round board
covered in lights and sensors.  You write the program on your laptop, send it
down a USB cable, and the board runs it.  Then you can unplug the board, take it
home, and it keeps running your program.

Today the program is small:  it makes one red light blink.  Blinking a light
is the classic first program for a board, the way "Hello, world" is for a
screen.

This chapter does it in three moves.

| Part | The idea |
|---|---|
| One | **Meet the board.**  What's on it, and how it plugs in. |
| Two | **Your first upload.**  Type a sketch, send it to the board, and read every line. |
| Three | **Once, and over and over.**  `setup()` runs once and `loop()` runs forever, the same deal as last quarter, with one big difference. |

> **Ask Sparky.**  This lesson's Sparky opens from the button on the Lesson 1
> page on Canvas.  Good things to ask it:  "the upload button says no port is
> selected," "what is the difference between setup and loop?", or "how do I
> make it blink faster?"  Tell it you're on Lesson 1.

---

# Part One - Meet the board

## 1.1  A computer you can hold

The chip in the middle of the board is a tiny computer called a
**microcontroller**.  It's slower than your laptop by a lot, and it can run one
program at a time.  What it has that your laptop doesn't is a ring of lights,
some buttons, a speaker, and a handful of sensors, all wired right to it.

Here's what's on your board, and the chapter where you'll use each part.

| On the board | What it does | Chapter |
|---|---|---|
| a small red light by the USB plug | blinks.  Today's whole job. | 1 |
| ten color lights in a ring | any color you can name in three numbers | 2 |
| a light sensor, printed with an eye | measures how much light reaches it | 2 and 4 |
| two buttons and a slide switch | things you press and flip | 3 |
| a speaker | beeps and plays notes | 3 |
| a thermometer and a microphone | measure how warm and how loud the room is | 4 |
| the shiny pads around the edge | feel your finger touching them | 5 |

You don't need to remember the table.  It's a map, and the chapters will send
you back to it.

## 1.2  Plug it in

Plug the small end of the USB cable into the board and the big end into your
laptop.  The cable does two jobs:  it gives the board power, and it carries
your program to it.

> **Watch out.**  Some USB cables only carry power.  They charge a phone just
> fine and can't carry a program at all.  If Part Two can't find your board,
> try a different cable before you try anything else.

Your board might start doing something as soon as it gets power:  lights, maybe
a sound.  That's the last program somebody put on it.  In a few minutes, yours
replaces it.

---

# Part Two - Your first upload

## 1.3  A new sketch

Open the **Arduino IDE**.  It's the program you'll write code in all quarter.
A program for a board is called a **sketch** here too, the same word Processing
used.

Make a new sketch with **File → New Sketch**.  Look at what's already in the
window:

```cpp
void setup() {
  // put your setup code here, to run once:

}

void loop() {
  // put your main code here, to run repeatedly:

}
```

You've seen this shape before.  Part Three is about how close it is to
Processing's `setup()` and `draw()`.

Save before you type anything:  **File → Save As**, and name it `HelloBoard`.

**Build it.**  Replace everything in the window with this.  Type it by hand.

```cpp
// Lesson 1 - Hello, Board!
#include <Adafruit_CircuitPlayground.h>

void setup() {
  CircuitPlayground.begin();
}

void loop() {
  CircuitPlayground.redLED(true);    // turn the red LED on
  delay(500);                        // wait half a second
  CircuitPlayground.redLED(false);   // turn it off
  delay(500);                        // wait again
}
```

## 1.4  Tell it which board

Your laptop can have more than one thing plugged in, and the IDE needs to know
which one is your board, and what kind of board it is.  Two settings, both in
the **Tools** menu.

**Build it.**  Choose **Tools → Board**, and pick **Adafruit Circuit
Playground**.  Then choose **Tools → Port**, and pick the port with *Circuit
Playground* in its name.

<!-- BOARD:  check the menu path and the port's name on a student laptop, with the board packages Jamf installs.  Written from the Arduino IDE 2.3 menus. -->

> **Photo:**  The Port menu, with the board picked.
>
> ![](screenshots/ch01_Port.png)
<!-- TO TAKE:  ch01_Port.png, the Tools → Port menu with a Classic plugged in. -->

You only do this once.  The IDE remembers your board until you plug in a
different one.

## 1.5  Verify, then Upload

Two buttons at the top left do the work.

| Button | What it does |
|---|---|
| **✓ Verify** | checks your code and builds it, all on your laptop |
| **→ Upload** | builds it, and then sends it down the cable to the board |

In Processing, **▶ Run** built your sketch and ran it in a window, in one
click.  Here the program runs on the board, so there's a step in the middle:
sending it there.  That step is called **uploading**.

**Build it.**  Press **✓ Verify** first.  Then press **→ Upload**, and watch the
board.

> **Check.**  The bottom of the IDE says it's done uploading.  The small red
> light by the USB plug blinks:  on for half a second, off for half a second,
> over and over.

<!-- BOARD:  check the upload message's wording and the blink on a real Classic. -->

> **Photo:**  Your first program, running on the board.
>
> ![](screenshots/ch01_Blink.png)
<!-- TO TAKE:  ch01_Blink.png, a Classic with the red LED lit, mid-blink. -->

If Verify stops with an error, check your code letter by letter against the
code in 1.3.  Step 1 makes the three most common mistakes on purpose.

## 1.6  Reading it, line by line

```cpp
// Lesson 1 - Hello, Board!
```

A comment, exactly like Processing's.  The board skips it.

```cpp
#include <Adafruit_CircuitPlayground.h>
```

This is Processing's `import` line, spelled a new way.  It brings in the
**library**, the tools Adafruit built for this board.  Every sketch this
quarter starts with it.

```cpp
void setup() {
  CircuitPlayground.begin();
}
```

`CircuitPlayground` is an **object**:  your board, in code.  Last quarter you
made each Blob yourself with `new`.  The library already made this one for
you, because there's only one board.

`.begin()` is a method, asked for with a dot, the way you asked a blob to
`drawSprite()`.  It wakes up all the parts on the board and gets them ready.
It goes first in `setup()`, every time.

```cpp
  CircuitPlayground.redLED(true);    // turn the red LED on
```

The red light is an **LED**, which stands for *light-emitting diode*.  An LED
is a tiny light that runs on very little electricity.  `true` turns it on, and
`false` turns it off.  You met `true` and `false` in Chapter 6 last quarter, as
the answers to a yes-or-no question.  Here they're the answer to *should the
light be on?*

> **Aside:  what turns it on**
>
> Electricity only moves when it has a complete path to follow, out and back.
> That path is called a **circuit**, and electricity moving along it is called
> **current**.  The return side of every circuit on the board is called
> **ground**.  `redLED(true)` lets current flow from the chip, through the LED,
> to ground, and the LED lights.  `redLED(false)` stops it.

```cpp
  delay(500);                        // wait half a second
```

`delay()` makes the board wait.  Its number is in **milliseconds**, and a
thousand milliseconds make one second, so `500` is half a second.  While the
board waits, everything on it waits too.

---

# Part Three - Once, and over and over

`setup()` runs one time, when the board starts.  `loop()` runs over and over,
as long as the board has power.  That's Processing's `setup()` and `draw()`,
with new names on the second one.

Here's the big difference.  Processing ran `draw()` about sixty times a second,
one frame at a time, and painted a fresh background every frame.  `loop()` just
runs, as fast as the board can go, which is thousands of times a second.  The
board shows whatever you last told it to, until you tell it something else.
`delay()` is how you slow it down to a speed people can see.

So in one trip around `loop()`, the light goes on, the board waits, the light
goes off, the board waits, and then `loop()` starts again from the top.

## Step 1 - Break it on purpose

Every sketch you write will stop with an error sooner or later.  Make three on
purpose now, while you know exactly what you broke.  Make each break, press
**✓ Verify**, read the message at the bottom, and fix it before the next one.

**Build it.**  Delete the `#include` line, and Verify.

> **Check.**  It stops, and the message reads:
>
> ```
> error: 'CircuitPlayground' was not declared in this scope
> ```

The IDE has never heard of `CircuitPlayground`, because the line that brings in
the library is gone.  That's last quarter's `Cannot find a class or type named
“Blob”`, in a new accent.  Put it back.

**Build it.**  Change `redLED` to `redled`, with a small `l`, and Verify.

> **Check.**  The message reads:
>
> ```
> error: 'class Adafruit_CircuitPlayground' has no member named 'redled'
> ```

*Member* means something that belongs to the object, like a method.  Capital
letters count here, exactly as they did in Processing.  Fix it.

**Build it.**  Delete the semicolon after the first `delay(500)`, and Verify.

> **Check.**  The message reads:
>
> ```
> error: expected ';' before 'CircuitPlayground'
> ```

*Before `CircuitPlayground`* is the next line's first word.  When a message
points at a line that looks fine, look at the line above it.  Put the semicolon
back, and Upload again to make sure your light is blinking.

<!-- The messages are from GCC 9, the native compiler on the build Mac.  Students on Rosetta get GCC 7, which can word them a little differently and highlight a different line for the semicolon.  Check on a student laptop. -->

## Step 2 - Once

What would happen if all four lines ran just once?  Make a guess before you try
it.

**Build it.**  Cut the four lines out of `loop()` and paste them into `setup()`,
under `begin()`.  Leave `loop()` empty, braces and all:

```cpp
void setup() {
  CircuitPlayground.begin();
  CircuitPlayground.redLED(true);    // turn the red LED on
  delay(500);                        // wait half a second
  CircuitPlayground.redLED(false);   // turn it off
  delay(500);                        // wait again
}

void loop() {
}
```

Upload it, and watch closely.

> **Check.**  The red light blinks one time, right after the upload, and then
> it's dark for good.

<!-- BOARD:  check on a real Classic. -->

`setup()` ran once, so the light blinked once.  Then the board went around
`loop()` thousands of times a second, and `loop()` was empty.  Put the
four lines back in `loop()`, and Upload.

## Step 3 - Faster and slower

**Build it.**  Change both `500`s to `100`, and Upload.

> **Check.**  A fast blink, five times a second.

Now try `2000` in both.  Then try `5`.

> **Check.**  At `2000`, two seconds on and two off.  At `5`, it blinks so
> fast that it stops looking like blinking at all, and just looks dim.

<!-- BOARD:  check how 5 looks on a real Classic.  5 on and 5 off is 100 blinks a second, past the point eyes blur them.  20 would be 25 a second, which can still flicker. -->

Your eyes can only catch so many blinks a second.  Past that, they blur the
blinks together into one steady, dimmer light.

Here's one more.  Set them back to `500`, and then delete only the **second**
`delay(500)`, the one at the bottom of `loop()`.  Make a guess, then Upload.

> **Check.**  The light looks like it's on all the time.

<!-- BOARD:  check on a real Classic. -->

It still turns off.  But `redLED(false)` is the last line now, so `loop()` goes
right back to the top and turns it on again, a tiny fraction of a second later.
The light is off for so short a time that your eyes can't catch it.  Put the
`delay(500)` back.

## Step 4 - Unplug it

**Build it.**  Unplug the USB cable.  Then plug the board into a different USB
port, or into a phone charger.

> **Check.**  It blinks, the same as before.

<!-- BOARD:  check on a real Classic, from a phone charger. -->

The program lives on the board now.  Your laptop only had to send it once, and
the board runs it every time it gets power, until somebody uploads something
else.  So the board you take home today blinks your program.

## Step 5 - Your own blink

**Your turn.**  Make the light blink a pattern of your own.  Add more
`redLED()` and `delay()` lines to `loop()`, in any order you want.  A heartbeat
is two quick blinks and a pause.  A lighthouse is a short flash and a long dark.

**Optional:**  blink a message.  In Morse code, a short blink is a dot and a
long blink is a dash.  `S` is three dots and `O` is three dashes, so S-O-S is
three short, three long, three short.

## 1.7  Hand it in

This quarter you hand in two things:  your sketch, and a short video of your
board running it.  Record the video in **Photo Booth**, holding the board up
to the camera so it fills the frame.  Ten seconds of your pattern is plenty.

Appendix 1, at the back of the book, walks through both:  zipping the sketch,
recording the video, and uploading them to Canvas.

---

## Chapter summary

You started with a board you'd never programmed.  You end with a light that
blinks a pattern you wrote, running on the board by itself.

| You built | It's an example of |
|---|---|
| `#include <Adafruit_CircuitPlayground.h>` | bringing in a **library** |
| `CircuitPlayground.begin()` | asking an **object**, your board, for a method |
| `redLED(true)` and `redLED(false)` | an **LED** on a **circuit**, switched by code |
| `delay(500)` | waiting, in **milliseconds** |
| the four lines moved into `setup()`, and back | `setup()` runs once, and `loop()` runs forever |
| three errors, made on purpose | reading an error message |
| the board, blinking from a charger | the program lives on the board after an **upload** |

### New syntax in this chapter

| Syntax | Where you met it |
|---|---|
| `#include <...>` | 1.6 |
| `CircuitPlayground.begin()` | 1.6 |
| `CircuitPlayground.redLED(true)` | 1.6 |
| `delay(milliseconds)` | 1.6 |
| `void loop() { }` | 1.3, Part Three |

### Vocabulary

**circuit** -- a complete path that electricity can follow, out and back.
(1.6)

**current** -- electricity moving along a circuit.  (1.6)

**ground** -- the return side of every circuit on the board.  (1.6)

**LED** -- a light-emitting diode:  a tiny light that runs on very little
electricity.  (1.6)

**library** -- a set of tools somebody else built for you to use.  Adafruit
built the one for this board.  (1.6)

**microcontroller** -- a tiny computer on a chip, built to run one program and
control the parts wired to it.  (1.1)

**millisecond** -- a thousandth of a second.  `delay(1000)` waits one second.
(1.6)

**sketch** -- a program, in the Arduino IDE as in Processing.  (1.3)

**upload** -- to send a sketch from your laptop to the board.  (1.5)

### Check your understanding

1. What's the difference between **✓ Verify** and **→ Upload**?
2. Which runs once, `setup()` or `loop()`?  What happened when the blink moved
   into the other one?
3. How long does `delay(250)` wait?
4. Your sketch stops with `'CircuitPlayground' was not declared in this
   scope`.  What do you check first?
5. Why did the light look like it was on all the time when the second `delay()`
   was gone?
6. You unplug the board and plug it into a charger at home.  What does it do,
   and why?

## What's next

One red light is a start.  There are ten more lights on the board, and each one
can be any color you can make with three numbers, the same three numbers you
used all last quarter.  In Chapter 2 you'll find out that the same numbers
don't make the same colors on the board, and why.
