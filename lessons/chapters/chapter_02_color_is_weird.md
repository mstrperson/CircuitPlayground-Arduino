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

The video from class is [*Brown; color is weird*](https://www.youtube.com/watch?v=wh4aWZRtTwU), from
Technology Connections.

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

## 2.6  Pick a path

Your ring is lit, and you know two reasons a color can surprise you.  Pick a path,
and switch whenever you want.  The star at the end of each one is **Made It Mine**,
the goal for everyone.

> **Path:  Match your color**
>
> **Start here.**  Take the color you gave your character last quarter, and put it on
> pixel `0`.  Look at it beside your screen.  Change one number at a time until the
> two look alike, and write down what it took.
>
> **Keep going.**  Fill the ring with the rest of your game's colors, or with a
> rainbow.  Which color is the hardest one to match?
>
> ⭐ **Made It Mine.**  My pixel looks as close to my screen as I can get it, and I can
> say which number I changed the most, and why.

> **Path:  Color by number**
>
> **Start here.**  Find a partner, and close the laptops.  Write three color numbers
> on paper.  Your partner says what a *pixel* would show, and what a *screen* would
> show.  Then trade.
>
> **Keep going.**  Go the other way.  Name something, like a lime or a sunset, and
> your partner writes three numbers for it.  Then open a laptop and try them.
>
> ⭐ **Made It Mine.**  I wrote the numbers for a color on paper, I said what the pixel
> would show, and I tried it to find out.

> **Path:  Two numbers, one color**
>
> **Start here.**  Delete the `setBrightness(255)` line.  Set pixel `5` to
> `13, 0, 0` and pixel `6` to `24, 0, 0`, and Upload.  They're faint, so lift the
> diffuser to look.  Then put the diffuser and the `setBrightness(255)` line back,
> and look again.
>
> **Keep going.**  `24` and `25` are only one apart.  Delete the line again, and see
> whether they match.  Keep counting up.  Where's the next number that changes the
> light?
>
> ⭐ **Made It Mine.**  I found my own two numbers that the board turns into the same
> light, and I can explain why they match.

> **Path:  Even steps**
>
> **Start here.**  `255`, `128`, `64`, and `32` don't look like even steps.  Pick
> five reds for pixels `5` to `9` that do, from as bright as they go down to nearly
> off.
>
> **Keep going.**  Try your same five numbers in blue, and then in green.  Do they
> still look even?  Then try ten steps, all the way around the ring.
>
> ⭐ **Made It Mine.**  My partner agrees that my steps look even, and I can say what's
> strange about the numbers it took.

> **Path:  Make it move**
>
> **Start here.**  Take the colors out of `setup()`.  In `loop()`, light pixel `0`,
> wait, and turn it off with `0, 0, 0`.  Do the same for pixel `1`, and then `2`.
>
> **Keep going.**  That's a lot of lines that say the same thing.  Write a function
> for one hop, below `loop()`:
>
> ```cpp
> void hop(int pixel) {
>   CircuitPlayground.setPixelColor(pixel, 0, 0, 255);
>   delay(200);
>   CircuitPlayground.setPixelColor(pixel, 0, 0, 0);
> }
> ```
>
> `int pixel` is a box, and you fill it when you use the function.  `hop(0);` lights
> pixel `0`, and `hop(7);` lights pixel `7`.  Now send a light around the ring, or
> back and forth.
>
> ⭐ **Made It Mine.**  A light travels my ring the way I planned, and I can point to
> the line that turns the old one off.

<!-- BOARD:  hop(0), hop(1), hop(2) filmed on a real Classic:  one light walks 0, 1, 2 and starts over.  At the default brightness the board stores 13 and 24 both as 1, and 25 as 2;  read back from the board. -->

> **Ask Sparky.**  Start your path first, and then say what you tried and what the
> ring did.  Good things to ask:  "I'm matching orange, and it looks too yellow.
> Which number would you change?", "My light moves, but the old ones stay on.  What
> should I check?", or "What else could a ring of ten lights do?"  The button is on
> the Lesson 2 page on Canvas.

### Hand it in

The last five minutes of class are for turning in your work.  Stop where you are.

1. Put the diffuser on, and record ten seconds of your ring in **Photo Booth**.
2. Open the Lesson 2, Day 1 assignment on Canvas.  Turn in the sketch from your path,
   and the video.
3. Add a sentence or two about what you found out.

### Where am I today?

| Level | What it looks like |
|---|---|
| **Getting Started** | My ring is dark.  **Next step:**  press Verify and read the message, or look for `CircuitPlayground.begin();` in `setup()`. |
| **Got It Working** | The colors from 2.2 are lit on my ring. |
| **Made It Mine** ⭐ | …and I did what the star on my path says.  This is the goal for everyone. |
| **Went Beyond** | …and I took it somewhere the lesson didn't ask for. |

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
  byte red, green, blue;                             // three empty boxes
  CircuitPlayground.senseColor(red, green, blue);    // look, and fill them in
  CircuitPlayground.setPixelColor(6, red, green, blue);   // show it across the ring
  delay(1000);                                       // keep it lit for a second
}
```

| The code | What it does |
|---|---|
| `clearPixels()` | turns all ten off, so the sensor sees only its own light |
| `byte red, green, blue;` | makes three boxes.  A `byte` is a whole number from `0` to `255`, the size of one color number. |
| `senseColor(red, green, blue)` | looks, and fills in the three boxes |
| `setPixelColor(6, red, green, blue)` | shows the color on the far side of the ring |

> **Watch out.**  Type `int` in place of `byte`, and Verify stops with a long
> message that starts:
>
> ```
> error: cannot bind non-const lvalue reference of type 'uint8_t&'
> ```
>
> All it means is *these boxes are the wrong type.*  `uint8_t` is C++'s own name for a
> `byte`.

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

## 2.11  Pick a path

Your board can look at a color and copy it.  Pick a path, and switch whenever you
want.  The star is **Made It Mine**, the goal for everyone.

> **Path:  Color hunt**
>
> **Start here.**  Try at least five things:  something bright, something dark,
> something shiny, something white, and something black.  Write down what each one is,
> and what pixel `6` shows.
>
> **Keep going.**  Pick one that came out wrong.  Which of the three numbers do you
> think was too big?  Find something else that goes wrong the same way.
>
> ⭐ **Made It Mine.**  I found one thing the board copies well and one it gets wrong,
> and I can say why I think it missed.

> **Path:  Be the sensor**
>
> **Start here.**  Find a partner, and leave the keyboards alone.  Secretly pick
> something in the room with a strong color.  Say how much of each flash would bounce
> back:  "red, a lot;  green, a little;  blue, a little."  Your partner finds the
> thing.
>
> **Keep going.**  Use numbers from `0` to `255`.  Then try something white,
> something black, and something purple.  Hold each one up to the board, and see
> whether it agrees with you.
>
> ⭐ **Made It Mine.**  My partner found my color from what I said, and I can explain
> what bounces back from something white and something black.

> **Path:  Fool the sensor**
>
> **Start here.**  Hold up nothing at all.  Does pixel `6` still show something?  Where
> did that light come from?
>
> **Keep going.**  Fill your laptop's screen with bright red.  Make a guess, and then
> hold the eye almost touching the screen.  What does pixel `6` show?  Now take out
> the three `gamma8()` lines and try it again.  Glass is shiny, so whose light is the
> sensor seeing?
>
> ⭐ **Made It Mine.**  I can make the board show the wrong color whenever I want to, and
> I can explain where the light it saw came from.

<!-- BOARD:  checked on a real Classic, by eye and by reading its numbers.  Red screen:  pixel 6 is dark with gamma8(), and white without it.  lightSensor() reads 0 to 5 against the red screen, and senseColor() about 10, 15, 15, which is pixel 1's flash off the glass.  Red alarm works too.  Change the color:  with red held up, the trade shows blue and 255 - red shows blue-green. -->

> **Path:  Red alarm**
>
> **Start here.**  Your three boxes are just numbers, so an `if` can compare them.
> Add this right before `delay(1000);`, and hold up something red:
>
> ```cpp
>   if (red > green && red > blue) {
>     CircuitPlayground.redLED(true);
>   } else {
>     CircuitPlayground.redLED(false);
>   }
> ```
>
> **Keep going.**  What sets it off that shouldn't?  Make it pickier:
> `red > green + 20`.  Or have the ring light up one way for red things and another
> way for blue ones.
>
> ⭐ **Made It Mine.**  My board does something I chose when it sees the color I chose,
> and I can explain the `if` that decides.

> **Path:  Change the color**
>
> **Start here.**  In the `setPixelColor(6, …)` line, trade two of the boxes:
> `blue, green, red`.  Make a guess, and then hold up something red.
>
> **Keep going.**  `255 - red` is big when `red` is small.  Do that to all three, and
> see what a color turns into.  Then use more of the ring, so the real color and yours
> show side by side.
>
> ⭐ **Made It Mine.**  My board turns every color into a different one, by a rule I
> picked, and I can say ahead of time what it will do to red.

> **Ask Sparky.**  Good things to ask today:  "It copies my blue folder, and my green
> pencil comes out grey.  How could I find out why?", "My red alarm goes off for
> everything.  What should I check?", or "What could I make with a board that knows
> colors?"  Say what you tried first.

### Hand it in

The last five minutes of class are for turning in your work.

1. Record ten seconds in **Photo Booth**.  Hold things up to the eye, and say what
   each one is.
2. Open the Lesson 2, Day 2 assignment on Canvas.  Turn in your `ColorSensor` sketch,
   and the video.
3. Add a sentence or two about what you found out.

### Where am I today?

| Level | What it looks like |
|---|---|
| **Getting Started** | Pixel `6` isn't showing a color yet.  **Next step:**  press Verify, and check that your three boxes say `byte`. |
| **Got It Working** | Pixel `6` lights up in a color when I hold something against the eye. |
| **Made It Mine** ⭐ | …and I did what the star on my path says.  This is the goal for everyone. |
| **Went Beyond** | …and I took it somewhere the lesson didn't ask for. |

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
| a function with a box to fill, `void hop(int pixel)` | 2.6 |
| `CircuitPlayground.clearPixels()` | 2.8 |
| `byte`, and three variables in one line | 2.8 |
| `CircuitPlayground.senseColor(red, green, blue)` | 2.8 |
| `CircuitPlayground.gamma8(number)` | 2.10 |

### Vocabulary

**byte** -- a whole number from `0` to `255`, the size of one color number.  (2.8)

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
