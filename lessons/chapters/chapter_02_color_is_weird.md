# Chapter 2 - Color Is Weird

*The same three numbers make a different color on the board, and the board can
look back.*

---

The ten lights on your board take the same three color numbers you used all last
quarter.  So type in your favorite Processing color, and it should look the same.
It doesn't.  This chapter finds out why, and then the board gets to look at color
too.

It takes two meetings.  Sections 2.1 to 2.6 are the first, and 2.7 to 2.11 are the
second.

You'll need a **diffuser** both days:  plain paper, tissue paper, or gauzy cloth
to hold over the lights.  They're too bright to look at up close, and a diffuser
spreads each one into a soft glow.

> **Ask Sparky.**  This lesson's Sparky opens from the button on the Lesson 2
> page on Canvas.  Good things to ask it:  "why does my color look different on
> the board?", "which pixel is number 0?", or "what does uint8_t mean?"  Tell it
> you're on Lesson 2.

---

# Day 1 - Same numbers, different light

## 2.1  Ten pixels

The ten lights in the ring are called **NeoPixels**.  Each one is three tiny
lights packed together:  red, green, and blue.  Your three numbers set how bright
each one shines, and your eye mixes them into one color.

The pixels are numbered `0` to `9`.

**Build it.**  Make a new sketch, save it as `ColorIsWeird`, and type this in.

```cpp
// Lesson 2 - Color Is Weird
#include <Adafruit_CircuitPlayground.h>

void setup() {
  CircuitPlayground.begin();
  CircuitPlayground.setPixelColor(0, 255, 80, 80);     // Chapter 1's blob
}

void loop() {
}
```

`setPixelColor()` takes four numbers:  which pixel, then red, green, and blue.
This color is your first blob's, from last quarter.  A pixel keeps its color until
you give it a new one, so once, in `setup()`, is enough.

> **Check.**  One pixel lights up pink, just left of the USB plug when the plug
> points up.

<!-- BOARD:  checked on a real Classic.  The numbers run counterclockwise from there. -->

**Your turn.**  Change the `0` to `9`, then `1`, then `5`, and Upload each time.
Work out which way the numbers go around the ring.

## 2.2  Processing's colors, side by side

**Build it.**  Put the first line back to pixel `0`, and add four more pixels:

```cpp
void setup() {
  CircuitPlayground.begin();
  CircuitPlayground.setPixelColor(0, 255, 80, 80);     // Chapter 1's blob
  CircuitPlayground.setPixelColor(1, 255, 255, 0);     // yellow
  CircuitPlayground.setPixelColor(2, 150, 75, 0);      // brown?
  CircuitPlayground.setPixelColor(3, 128, 128, 128);   // grey?
  CircuitPlayground.setPixelColor(4, 10, 10, 10);      // a very dark grey
}
```

Upload, put the diffuser over the ring, and compare with the same numbers in
Processing's **Tools → Color Selector**.

> **Check.**  Yellow looks about right.  Brown looks orange.  Grey looks pale blue.
> Pixel `4` looks off.

<!-- BOARD:  checked on a real Classic, under one sheet of printer paper.  By eye:  0 plain pink, 2 orange, 3 pale blue.  On camera:  1 yellow, 4 off. -->

> **Photo:**  Five of Processing's colors, under paper.  Pixel `4` is off.  A camera
> sees light a little differently from you:  the purple one looks pink in person.
>
> ![](screenshots/ch02_SideBySide.jpg)

There are two reasons.  One is the board, and one is your eyes.

## 2.3  The board turns itself down

`begin()` turns every pixel way down, to less than a tenth of what you wrote.  At
full brightness the pixels are painful to look at.

| You write | The pixel gets |
|---|---|
| `255` | `20` |
| `150` | `12` |
| `128` | `10` |
| `80` | `6` |
| `13` | `1` |
| `12` or less | `0` |

That's why pixel `4` is dark:  `10` shrinks to `0`.  On a screen, `0, 0, 0` is
black.  On a pixel, it means no light at all.

**Build it.**  Diffuser on.  Add one line right after `begin()`, and Upload:

```cpp
  CircuitPlayground.begin();
  CircuitPlayground.setBrightness(255);    // all the way up:  use a diffuser
```

`setBrightness()` takes a number from `0` to `255`.  At `255`, each pixel gets
exactly the numbers you wrote.

> **Check.**  Everything is much brighter, and pixel `4` is lit:  a faint glow.  Its
> color is hard to name, because light from pixel `3` spills over it.  If your lights
> run together, add another sheet of paper.

<!-- BOARD:  checked on a real Classic, by eye, under printer paper.  The four bright pixels can be told apart under one sheet, and more sheets separate them better. -->

> **Watch out.**  `setBrightness()` goes before any `setPixelColor()`.  At the
> bottom of `setup()`, it's too late:  pixel `4` was already shrunk to `0`, and
> turning up `0` still gives `0`.

## 2.4  Brown needs a picture

The numbers reach the pixel whole now, and brown still looks orange.  This part is
your eyes.

Brown is dark orange.  It looks brown when there are brighter things all around it.
A screen always has something brighter nearby.  A pixel glowing by itself has no
neighbors, so you see what's really there:  orange light, not very much of it.
Grey works the same way.  It's dim white, next to something brighter.

The pale blue is the pixel's doing.  Equal amounts of red, green, and blue make grey
on your screen.  A pixel's three lights aren't balanced the way a screen's are, so
the same three numbers lean toward blue.

The video from class is *Brown; color is weird*, from Technology Connections.

**Build it.**  Change pixel `1`, right next to the brown, to full white:
`255, 255, 255`.  Upload.  Does the brown look any browner?  Compare with the
person next to you.

> **Check.**  It's still orange.

<!-- BOARD:  checked by eye on a real Classic, under paper and under tissue:  orange both times. -->

Your screen is made of pixels too, millions of them, too small to see one at a time.
They blend into one picture, and the brown is part of that picture, with brighter
colors touching it on every side.  The ring has ten big lights with dark board
between them.  Your eyes see ten separate lights, so the brown one never gets to be
part of a picture.

## 2.5  Brightness isn't even

**Build it.**  Light four more pixels, all red:

```cpp
  CircuitPlayground.setPixelColor(5, 255, 0, 0);
  CircuitPlayground.setPixelColor(6, 128, 0, 0);
  CircuitPlayground.setPixelColor(7, 64, 0, 0);
  CircuitPlayground.setPixelColor(8, 32, 0, 0);
```

`128` is half of `255`.  Does pixel `6` look half as bright as pixel `5`?

> **Check.**  Pixel `6` looks nearly as bright as pixel `5`.

<!-- BOARD:  checked by eye on a real Classic, under several layers of tissue. -->

The pixel really is putting out half the light.  Your eyes are good at telling dim
lights apart, and bad at telling bright ones apart, so the top half of the numbers
all look pretty bright.

## 2.6  Match your own color

**Your turn.**  Take the color you gave your character last quarter.  Put it on a
pixel, and change its three numbers until it looks like the one on your screen.
Write down which numbers it took.

**Optional:**  light all ten pixels, a rainbow around the ring.

In the last five minutes of class, record a video of your ring with the diffuser on.
Turn in your sketch and the video on Canvas.

---

# Day 2 - The board can see

## 2.7  How the light sensor sees color

Find the eye printed on your board.  That's the **light sensor**.  A **sensor**
measures something about the world and turns it into a number.  This one measures
*how much* light reaches it, so a bright red and a bright green look the same to
it.

The board gets around that with a trick.  Pixel `1` sits right beside the eye.  The
board flashes it red, and measures how much light bounces back off whatever you're
holding up.  Then it does the same with green, and then blue.  A red thing bounces
back lots of red, and not much green or blue.

Three flashes, three numbers.

## 2.8  Read a color, and copy it

**Build it.**  Make a new sketch, save it as `ColorSensor`, and type this in.

```cpp
// Lesson 2, Day 2 - The Board Can See
#include <Adafruit_CircuitPlayground.h>

void setup() {
  CircuitPlayground.begin();
  CircuitPlayground.setBrightness(255);
}

void loop() {
  CircuitPlayground.clearPixels();                   // all ten pixels off
  uint8_t red, green, blue;                          // three empty boxes
  CircuitPlayground.senseColor(red, green, blue);    // look, and fill them in
  CircuitPlayground.setPixelColor(6, red, green, blue);   // show it across the ring
  delay(1000);                                       // keep it lit for a second
}
```

| The code | What it does |
|---|---|
| `clearPixels()` | turns all ten off, so the sensor sees only its own light |
| `uint8_t red, green, blue;` | makes three boxes.  `uint8_t` means a whole number from `0` to `255`, the size of one color.  Copy it exactly. |
| `senseColor(red, green, blue)` | looks, and fills in the three boxes |
| `setPixelColor(6, red, green, blue)` | shows the color on the far side of the ring |

> **Watch out.**  Type `int` in place of `uint8_t`, and Verify stops with a long
> message that starts:
>
> ```
> error: cannot bind non-const lvalue reference of type 'uint8_t&'
> ```
>
> All it means is *these boxes are the wrong type.*

Take the diffuser off the side with the eye, and Upload.

> **Check.**  Once a second, pixel `1` flashes red, green, and blue, very fast.
> Then pixel `6` lights up in a color.

<!-- BOARD:  checked by eye on a real Classic. -->

**Build it.**  Hold something red against the eye, almost touching it.  Then try
green, and blue.

> **Check.**  Pixel `6` copies the color.  It looks pale, though:  red comes out
> more pink than red.

<!-- BOARD:  red checked on a real Classic, with a shiny red object:  pink.  Blue and teal were tried only with gamma8(). -->

## 2.9  Washed out

That pale look is called **washed out**.  It's the color with white mixed in.

The white comes from light that never touched your red thing:  the room's light,
and light from pixel `1` that goes sideways, straight into the eye.  It adds to
red, green, and blue all at once, and all three together make white.

**Build it.**  Make a guess first:  in a darker spot, will the copy look more
washed out, or less?  Then hold up your red thing again, and cup your other hand
around it to block the room's light.

> **Check.**  It may still look pink.  Your hand blocks the room's light, and the
> light from pixel `1` still gets in.  A shiny thing is even harder, because the
> shine bounces back every color.

<!-- BOARD:  checked by eye on a real Classic with one shiny red object:  pink both times. -->

## 2.10  Even out the brightness

Remember 2.5:  your eyes see `128` as nearly as bright as `255`.  `gamma8()` takes
one color number and hands back a new one, turned down to match your eyes.

| You give `gamma8()` | It hands back |
|---|---|
| `255` | `255` |
| `192` | `122` |
| `128` | `42` |
| `64` | `7` |
| `32` | `1` |

**Build it.**  Add three lines, between `senseColor()` and `setPixelColor()`:

```cpp
  CircuitPlayground.senseColor(red, green, blue);    // look, and fill them in
  red = CircuitPlayground.gamma8(red);               // even out the brightness
  green = CircuitPlayground.gamma8(green);
  blue = CircuitPlayground.gamma8(blue);
  CircuitPlayground.setPixelColor(6, red, green, blue);   // show it across the ring
```

Each line takes the number out of a box, turns it down, and puts it back in the
same box.  Upload, and hold up your red thing again.

> **Check.**  The copy looks darker and stronger:  more red, less pink.

<!-- BOARD:  checked by eye on a real Classic:  shiny red is distinctly redder, a duller red comes out darker, pale blue copies well, teal is harder. -->

## 2.11  What does it see well?

**Your turn.**  Try at least five things:  something bright, something dark,
something shiny, something white, and something black.  Which ones does pixel `6`
copy best?  Which ones does it get wrong, and what does it show?

**Optional:**  show the sensed color on all ten pixels, with ten
`setPixelColor()` lines.

In the last five minutes of class, record a video of three things held up to the eye.
Say what each one is as you hold it up.  Turn in your `ColorSensor` sketch and the
video on Canvas.

---

## Chapter summary

A pixel is red, green, and blue light, and what you see depends on the board, your
eyes, and what's next to it.  The light sensor only measures how much light, so
the board flashes three colors to work out one.

### New syntax in this chapter

| Syntax | Where you met it |
|---|---|
| `CircuitPlayground.setPixelColor(pixel, r, g, b)` | 2.1 |
| `CircuitPlayground.setBrightness(0 to 255)` | 2.3 |
| `CircuitPlayground.clearPixels()` | 2.8 |
| `uint8_t`, and three variables in one line | 2.8 |
| `CircuitPlayground.senseColor(red, green, blue)` | 2.8 |
| `CircuitPlayground.gamma8(number)` | 2.10 |

### Vocabulary

**diffuser** -- paper or cloth over a light that spreads it into a soft glow.
(opening)

**light sensor** -- the part printed with an eye.  It measures how much light
reaches it.  (2.7)

**NeoPixel** -- one of the ten color lights in the ring:  a red, a green, and a
blue light packed together.  (2.1)

**sensor** -- a part that measures something about the world and turns it into
a number.  (2.7)

**washed out** -- a color with white mixed in, so it looks paler than it should.
(2.9)

### Check your understanding

1. On a screen, `0, 0, 0` is black.  What is it on a pixel?
2. Why does `setBrightness()` have to come before the colors?
3. Why does brown look orange on a pixel by itself?
4. The light sensor only measures how much light.  How does the board tell red
   from green with it?
5. Name two places the extra light comes from that washes out the copy.

## What's next

So far the board does the same thing every time.  In Chapter 3 you get a say while
it runs:  two buttons and a switch, and a speaker to make some noise.
