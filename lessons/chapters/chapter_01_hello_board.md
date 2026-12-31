# Chapter 1 - Hello, Board!

*Your program leaves the laptop and runs on something you can hold.*

---

Last quarter, everything you built lived in a window on your screen.  This
quarter your program runs on a **Circuit Playground**, a small round board
covered in lights and sensors.  You write the program on your laptop and send it
down a USB cable.  Then you can unplug the board, take it home, and it keeps
running your program.

Today the program is small:  it makes one red light blink.

---

## 1.1  Meet the board

The chip in the middle is a tiny computer called a **microcontroller**.  It runs
one program at a time.  Everything else on the board is wired to it.

| On the board | What it does | Chapter |
|---|---|---|
| a small red light by the USB plug | blinks | 1 |
| ten color lights in a ring | any color you can name in three numbers | 2 |
| a light sensor, printed with an eye | measures how much light reaches it | 2 and 4 |
| two buttons and a slide switch | things you press and flip | 3 |
| a speaker | beeps and plays notes | 3 |
| a thermometer and a microphone | measure how warm and how loud the room is | 4 |
| the shiny pads around the edge | feel your finger touching them | 5 |

> **Photo:**  Every part in the table.  There are ten color lights, and one of them
> is labeled.
>
> ![](screenshots/ch01_Tour.jpg){width=6.2in}

**Build it.**  Plug the small end of the cable into the board and the other end into
your laptop.  The cable brings the board power, and it carries your program.
The board might light up or make a sound.  That's the last program somebody put
on it.

> **Watch out.**  Your MacBook Neo has two USB-C ports, side by side on the left.
> They look the same, and they aren't.  Here's a habit that always works:
>
> | Port | Use it for |
> |---|---|
> | the back one, by the screen's hinge | your board |
> | the front one, closer to you | your charger |
>
> The cable matters too.  Some USB cables only carry power.  If your laptop can't
> find your board, try a different cable first.

## 1.2  Type the sketch

Open the **Arduino IDE**.  A program for a board is called a **sketch**, the same
as in Processing.  Choose **File → New Sketch**, then **File → Save As**, and name
it `HelloBoard`.

**Build it.**  Replace everything in the window with this.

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

| The code | What it does |
|---|---|
| `#include <...>` | brings in the **library**, the tools Adafruit built for this board.  It's Processing's `import`, spelled a new way. |
| `CircuitPlayground` | an **object**:  your board, in code.  The library already made it for you. |
| `.begin()` | wakes up the parts on the board.  It goes first in `setup()`, every time. |
| `redLED(true)` | turns the red **LED** on.  `false` turns it off. |
| `delay(500)` | makes the board wait.  The number is in **milliseconds**, and a thousand of them make one second. |

> **Aside:  what turns it on**
>
> Electricity needs a complete path to follow, out and back.  That path is a
> **circuit**, and electricity moving along it is **current**.  The return side
> is called **ground**.  `redLED(true)` lets current flow through the LED, and
> `redLED(false)` stops it.

## 1.3  Send it to the board

Processing had one button, **▶ Run**.  Here there are two.

| Button | What it does |
|---|---|
| **✓ Verify** | checks your code and builds it, all on your laptop |
| **→ Upload** | builds it, and then sends it down the cable to the board |

**Build it.**  In this order:

1. Click the **Select Board** box at the top.  Pick the line with `usbmodem` in it.
2. In the search box, type `circuit playground`.  Pick **Adafruit Circuit
   Playground Classic**.
3. Look for a ✓ in both lists, and click **OK**.
4. **✓ Verify**.  Wait for *Done compiling.*
5. **→ Upload**.  Wait for *Done uploading.*

<!-- BOARD:  done on Jason's Mac with a real Classic, IDE 2.3.11, both board packages installed.  The student laptops use Adafruit's package, which needs Arduino's installed too, so they should match.  Check on a student laptop. -->

> **Photo:**  The board on the left, and the port on the right.  The numbers after
> `usbmodem` may be different on your laptop.
>
> ![](screenshots/ch01_Port.png)

> **Check.**  The red light pulses while your program arrives.  Then the small red
> light by the USB plug, marked **#13**, blinks:  on for half a second, off for half
> a second, over and over.  The green light marked **On** only means the board has
> power.

<!-- BOARD:  the messages and the blink are from a real Classic.  The blink was timed on camera:  about half a second on, half a second off. -->

> **Photo:**  Your first program, running on the board.
>
> ![](screenshots/ch01_Blink.jpg)

### When Verify stops

Everybody's code stops with an error sooner or later.  The message at the bottom
tells you where to look.

| The message | What to look for |
|---|---|
| `expected ';' before 'CircuitPlayground'` | a missing semicolon, on the line *above* the one it names |
| `'CircuitPlayground' was not declared in this scope` | the `#include` line, missing or misspelled |
| `has no member named 'redled'` | capital letters:  it's `redLED` |

<!-- The messages are from GCC 9, the native compiler on the build Mac.  Students on Rosetta get GCC 7, which can word them a little differently and highlight a different line for the semicolon.  Check on a student laptop. -->

## 1.4  Once, and over and over

What would happen if all four lines ran in `setup()`?  Make a guess before you try
it.

**Build it.**  Cut the four lines out of `loop()` and paste them into `setup()`,
under `begin()`.  Leave `loop()` empty, braces and all, and Upload.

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

> **Check.**  The red light pulses while your program arrives, and then it's dark
> for good.  Your one blink comes right at the end of the pulsing, so it's hard to
> pick out.

**Build it.**  To see the blink by itself, unplug the board and plug it back in.
Watch the light marked **#13**.

> **Check.**  One blink, and then it's dark.

<!-- BOARD:  recorded on a real Classic.  The glow from the upload runs into the one blink with no dark gap.  Jason unplugged the board and plugged it back in, and saw the one blink. -->

`setup()` runs once, when the board starts, so the light blinked once.  `loop()`
runs over and over, as long as the board has power.  That's Processing's `setup()`
and `draw()`, with one big difference:  `draw()` ran about sixty times a second,
and `loop()` goes as fast as the board can, thousands of times a second.

Put the four lines back in `loop()`, and Upload.

## 1.5  Wait, and unplug

`delay()` slows `loop()` down to a speed people can see.

**Build it.**  Change both `500`s to `100`, and Upload.  Then try `5`.

> **Check.**  At `100` it's a fast blink.  At `5` it looks steady.  It's still
> blinking, faster than your eyes can follow.  The light is off half the time, so
> it's a little dimmer too, but that's hard to notice with nothing to compare it to.

<!-- BOARD:  100 checked on camera.  5 checked by eye:  steady, and the dimming shows only when it alternates with fully on.  5 on and 5 off is 100 blinks a second, past the point eyes blur them. -->

**Build it.**  Unplug the board, and plug it into a different USB port or a phone
charger.

> **Check.**  It blinks, the same as before.

<!-- BOARD:  check on a real Classic, from a phone charger. -->

The program lives on the board now, until somebody uploads another one.

## 1.6  Pick a path

Everybody has a blinking light.  Where you go next is up to you.  These paths go
in different directions, and you can start with any of them.  Switch whenever you
want.

The star at the end of each path is **Made It Mine**, the goal for everyone.

> **Path:  Make a pattern**
>
> **Start here.**  A heartbeat is two quick blinks and a pause.  Add more
> `redLED()` and `delay()` lines to `loop()` until your board has one.
>
> **Keep going.**  A lighthouse is a short flash and a long dark.  What else
> blinks?  Make a pattern that somebody could guess just by watching.
>
> ⭐ **Made It Mine.**  My board blinks a pattern I chose, and I can say which line
> makes each pause.

> **Path:  Be the board**
>
> **Start here.**  Find a partner, and leave the keyboards alone.  One of you reads
> the four lines in `loop()` out loud, in order, and starts over after the last
> one.  The other one is the light:  open your hand for on, close it for off, and
> count out the waits.
>
> **Keep going.**  Write a new pattern on paper, in code, and hand it over.  Does
> your partner do what you meant?  Fix it on paper, and then type it in.
>
> ⭐ **Made It Mine.**  I wrote a pattern on paper, my partner acted it out, and then I
> got it running on my board.

> **Path:  Break it on purpose**
>
> **Start here.**  Delete the semicolon after the first `delay(500)`, and press
> **✓ Verify**.  Read the message, and fix it.  Then try deleting the `#include`
> line, and then spelling `redLED` as `redled`.
>
> **Keep going.**  Break your sketch in a new way, and trade laptops.  Can your
> partner fix it using only the message?
>
> ⭐ **Made It Mine.**  I broke my sketch in a way I thought of myself, I fixed it, and I
> can say what the message was telling me.

> **Path:  The light that won't turn off**
>
> **Start here.**  Set both `delay()`s to `500`.  Then delete only the *second* one,
> at the bottom of `loop()`.  Make a guess, and Upload.
>
> **Keep going.**  The light looks like it's always on, and `redLED(false)` is still
> in there.  What's going on?  Think of a way to test your idea, and try it.
>
> ⭐ **Made It Mine.**  I tried my own test, and I can explain why the light looks like
> it's always on.

> **Path:  Send a message**
>
> **Start here.**  In Morse code, a dot is a short blink, and a dash is three times
> as long.  Blink S-O-S:  three dots, three dashes, three dots.
>
> **Keep going.**  That's a lot of lines that say the same thing.  Write a function
> for a dot, below `loop()`, the way you wrote `playGame()` last quarter:
>
> ```cpp
> void dot() {
>   CircuitPlayground.redLED(true);
>   delay(200);
>   CircuitPlayground.redLED(false);
>   delay(200);
> }
> ```
>
> Now `dot();` blinks one dot.  Write `dash()`, and then blink your name.
>
> ⭐ **Made It Mine.**  My board blinks a message I chose, and I can point to the code
> for each letter.

> **Ask Sparky.**  Class is where you learn the new thing.  Sparky is for afterward,
> when you're on a path and want to talk over an idea or get unstuck.  Try something
> first, and then say what you tried and what the board did.  Good things to ask:
> "What else could I make that blinks?", "I expected two quick blinks, and I only see
> one.  What should I check?", or "Here's my idea about why the light won't turn off.
> How could I test it?"  The button is on the Lesson 1 page on Canvas.

<!-- BOARD:  both checked on camera, on a real Classic:  with the second delay() gone the light never goes dark, and S-O-S blinks as written. -->

## 1.7  Hand it in

The last five minutes of class are for turning in your work.  Stop where you are.
It's fine if it isn't finished.

1. Open **Photo Booth**, and hold your board up to the camera so it fills the frame.
   Record ten seconds of it running.
2. Open the Lesson 1 assignment on Canvas.  Turn in the sketch from your path, and
   the video.
3. Add a sentence or two about what you found out.

Appendix 1 walks through it, with pictures.

### Where am I?

| Level | What it looks like |
|---|---|
| **Getting Started** | My sketch isn't on the board yet.  **Next step:**  press Verify and read the message, or check that the Select Board box shows my board. |
| **Got It Working** | The red light on my board blinks. |
| **Made It Mine** ⭐ | …and I did what the star on my path says.  This is the goal for everyone. |
| **Went Beyond** | …and I took it somewhere the lesson didn't ask for. |

---

## Chapter summary

`setup()` runs once.  `loop()` runs over and over.  Your program lives on the
board after you upload it.

### New syntax in this chapter

| Syntax | Where you met it |
|---|---|
| `#include <...>` | 1.2 |
| `CircuitPlayground.begin()` | 1.2 |
| `CircuitPlayground.redLED(true)` | 1.2 |
| `delay(milliseconds)` | 1.2 |
| `void loop() { }` | 1.2, 1.4 |

### Vocabulary

**circuit** -- a complete path that electricity can follow, out and back.  (1.2)

**current** -- electricity moving along a circuit.  (1.2)

**ground** -- the return side of every circuit on the board.  (1.2)

**LED** -- a light-emitting diode:  a tiny light that runs on very little
electricity.  (1.2)

**library** -- a set of tools somebody else built for you to use.  (1.2)

**microcontroller** -- a tiny computer on a chip that runs one program and
controls the parts wired to it.  (1.1)

**millisecond** -- a thousandth of a second.  (1.2)

**sketch** -- a program, in the Arduino IDE as in Processing.  (1.2)

**upload** -- to send a sketch from your laptop to the board.  (1.3)

### Check your understanding

1. What's the difference between **✓ Verify** and **→ Upload**?
2. Which runs once, `setup()` or `loop()`?
3. How long does `delay(250)` wait?
4. Your sketch stops with `'CircuitPlayground' was not declared in this
   scope`.  What do you check first?
5. You plug the board into a charger at home.  What does it do, and why?

## What's next

There are ten more lights on the board, and each one takes the same three color
numbers you used all last quarter.  In Chapter 2 you'll find out why the colors
come out wrong.
