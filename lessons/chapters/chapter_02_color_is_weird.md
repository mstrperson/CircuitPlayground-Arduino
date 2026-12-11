# Chapter 2 - Color Is Weird

*The same three numbers make a different color on the board, and the board can
look back.*

---

You spent last quarter mixing colors from three numbers.  `color(255, 80, 80)`
made your first blob that pink-red, and the Color Selector handed you any color
you wanted.  The ten lights on your board take the same three numbers, in the
same order.

So type your favorite Processing color into one of them, and it should look the
same.  It doesn't.  Some colors come out close, some come out wrong, and a few
don't show up at all.  This chapter finds out why, and the answer is partly the
board and partly your eyes.

Then the board gets to look at color too.  It has a sensor that can tell what
color you hold up to it, more or less.  The *more or less* is the interesting
part.

This chapter takes two meetings, and does it in four moves.

| Part | The idea |
|---|---|
| One | **Same numbers, different light.**  Processing's colors on the ring, and the board turning itself down. |
| Two | **Why brown disappears.**  What color depends on, besides the three numbers. |
| Three | **The board can see.**  A sensor that reads a color, and a pixel that copies it. |
| Four | **Washed out.**  Why the copy looks paler than the real thing. |

Parts One and Two are the first meeting.  Parts Three and Four are the second.

You'll need a **diffuser** both days:  a piece of plain paper, tissue paper, or
gauzy cloth to hold over the lights.  The lights are too bright to look at up
close, and a diffuser spreads each one into a soft glow you can actually see
the color of.

> **Ask Sparky.**  This lesson's Sparky opens from the button on the Lesson 2
> page on Canvas.  Good things to ask it:  "why does my color look different on
> the board?", "which pixel is number 0?", or "what does uint8_t mean?"  Tell it
> you're on Lesson 2.

---

# Part One - Same numbers, different light

## 2.1  Ten pixels

The ten lights in the ring are called **NeoPixels**.  Each one is really three
tiny lights packed together, a red one, a green one, and a blue one.  Your three
numbers set how bright each of the three shines, and your eye mixes them into one
color.  That's RGB, exactly as it worked on your screen.

The pixels are numbered `0` to `9`.  The first one is number `0`, which is how
counting works in most programming.

Make a new sketch, and save it as `ColorIsWeird`.

**Build it.**  Type this in.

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

`setPixelColor()` takes four numbers.  The first is which pixel.  The other three
are red, green, and blue, from `0` to `255`.  The color is Chapter 1's blob, from
last quarter.

Upload it.

> **Check.**  One pixel lights up, a dim pink-red.

<!-- BOARD:  check on a real Classic, and say which pixel 0 is in the plan. -->

> **Aside:  why `setup()` is enough**
>
> Last quarter, drawing your blob in `setup()` made it disappear, because
> `draw()` painted the background over it sixty times a second.  `loop()` paints
> no background.  A pixel keeps the last color you gave it until you give it a
> new one, so setting it once in `setup()` is enough, and `loop()` can be empty.

## Step 1 - Find them

Which one is pixel `0`?  It's the one that lit up.

**Build it.**  Change the `0` in `setPixelColor()` to `9`, and Upload.  Then try
`1`, and `5`.

**Your turn.**  Work out where the pixels are, and which way the numbers go
around the ring.  Mark pixel `0` on your diffuser, or remember where it is
compared to the USB plug.  You'll use the numbers all chapter.

## Step 2 - Processing's colors, side by side

**Build it.**  Put the first line back to pixel `0`, and add four more pixels
under it, each with a color from last quarter:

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

Before you upload, open Processing too, and its **Tools → Color Selector**.
Type each color's three numbers into the Color Selector, so the screen shows
you what that color looked like last quarter.

Upload, put the diffuser over the ring, and compare.

> **Check.**  Yellow looks about right.  Brown looks like a dim orange.  Grey
> looks like a dim white.  Pixel `4` is dark.  It looks off.

<!-- BOARD:  check every pixel's look on a real Classic, under a diffuser.  Pixel 4 being off is certain from the library's code (section 2.2);  the others are predictions. -->

> **Photo:**  Five of Processing's colors on the ring, under paper.
>
> ![](screenshots/ch02_SideBySide.png)
<!-- TO TAKE:  ch02_SideBySide.png -->

Two things are going on, and the first is the board.

## 2.2  The board turns itself down

`CircuitPlayground.begin()` does one thing you didn't ask for:  it turns every
pixel way down.  Before a color reaches the pixel, the board shrinks all three
numbers to less than a tenth of what you wrote.

| You write | The pixel gets |
|---|---|
| `255` | `20` |
| `150` | `12` |
| `128` | `10` |
| `80` | `6` |
| `13` | `1` |
| `12` or less | `0` |

That's why everything looks dim.  And it's why pixel `4` is dark:  `10` shrinks
to `0`, and `0, 0, 0` is a pixel that's switched off.

On a screen, `color(0, 0, 0)` is black, and black is a color you can paint
with.  On a pixel, `0, 0, 0` means no light at all.

The board turns itself down on purpose.  At full brightness the pixels are
painful to look at, and they use a lot more power.

## Step 3 - Turn it up

**Build it.**  Add one line right after `begin()`:

```cpp
  CircuitPlayground.begin();
  CircuitPlayground.setBrightness(255);                // all the way up:  use a diffuser
```

`setBrightness()` takes one number, from `0` to `255`.  The board started at
`20`, and `255` is all the way up, so now each pixel gets exactly the numbers you
wrote.  Keep the diffuser on, and Upload.

> **Check.**  Everything is much brighter, and pixel `4` is lit:  a faint grey
> glow.

<!-- BOARD:  check on a real Classic.  That pixel 4 lights is certain from the code;  how it looks is a prediction. -->

> **Watch out.**  `setBrightness()` goes right after `begin()`, before any
> `setPixelColor()`.  Put it at the bottom of `setup()`, and the board shrinks
> your colors first and turns them up afterward.  Pixel `4` was already shrunk
> to `0` by then, and turning up `0` still gives `0`.

---

# Part Two - Why brown disappears

The numbers reach the pixel whole now.  So why does brown still look orange?

## 2.3  Brown needs a neighbor

Your teacher has part of a video for this:  *Brown; color is weird*, from a
channel called Technology Connections.

Here's the idea.  Brown is dark orange.  It looks brown when something brighter
sits right next to it.  On a screen there's always something brighter nearby,
the rest of the window, so your eye calls it brown.  A pixel glowing by itself
under a sheet of paper has no brighter neighbor.  So your eye sees what's really
there:  orange light, not very much of it.

Grey works the same way.  Grey is dim white, with something brighter beside it.

## Step 4 - Give brown a neighbor

**Build it.**  Change pixel `1` from yellow to full white, `255, 255, 255`.  It
sits right next to the brown on pixel `2`.  Upload, and look at the brown.

Does it look any browner with a bright neighbor?  Compare your board with the
person next to you.  Then try changing pixel `1` to a bright orange,
`255, 150, 0`, and look again.

<!-- BOARD:  try this on a real Classic.  The chapter makes no prediction, on purpose:  what students see under different diffusers is part of the exploration. -->

## 2.4  Brightness isn't even

There's one more weird thing, and it's about your eyes.

**Build it.**  Light four more pixels, all red, at four different brightnesses:

```cpp
  CircuitPlayground.setPixelColor(5, 255, 0, 0);
  CircuitPlayground.setPixelColor(6, 128, 0, 0);
  CircuitPlayground.setPixelColor(7, 64, 0, 0);
  CircuitPlayground.setPixelColor(8, 32, 0, 0);
```

`128` is half of `255`, so pixel `6` should look half as bright as pixel `5`.
Upload, and see if it does.

> **Check.**  Pixel `6` looks nearly as bright as pixel `5`.  You have to get
> all the way down to `32` before a pixel looks dim.

<!-- BOARD:  check on a real Classic, under a diffuser. -->

The pixel really is putting out half the light at `128`.  Your eyes aren't
measuring tools, though.  They're very good at telling dim lights apart, and
much worse at telling bright ones apart, so the top half of the numbers all look
pretty bright.  Tomorrow you'll meet a method that fixes this.

## Your turn

**Your turn.**  Pick your favorite color from last quarter, the one you gave your
character.  Put it on a pixel, and then change its three numbers until the pixel
looks like your color on the screen.  Write down which numbers it took.  They're
probably not the ones you started with.

**Optional:**  light all ten pixels, a rainbow around the ring.  That's ten
`setPixelColor()` lines, one per pixel.

Hand in your sketch, and a video of your ring with the diffuser on.

---

# Part Three - The board can see

Last meeting you found out that a color on the board depends on more than
its three numbers.  Today the board reads a color from the world and turns it into three
numbers.

## 2.5  The light sensor

Find the eye printed on your board.  That's the **light sensor**.  A **sensor**
is a part that measures something about the world and turns it into a number.
The light sensor measures one thing:  how much light reaches it.

That's a problem for seeing color.  To a sensor that measures only *how much*,
a bright red and a bright green look the same.  So the board plays a trick.
Pixel `1` sits right next to the eye.  The board turns pixel `1` full red and
measures how much light bounces back off whatever you're holding up.  Then it
does the same with green, and then blue.  A red thing bounces back lots of red
light and not much green or blue, and that's how the board knows it's red.

Make a new sketch, and save it as `ColorSensor`.

**Build it.**  Type this in.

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

Read it before you upload.

`clearPixels()` turns all ten pixels off.  That way, the only light the sensor
sees is the light it makes itself.

> **Aside:  `uint8_t`**
>
> `uint8_t red, green, blue;` makes three variables at once, named `red`,
> `green`, and `blue`.  `uint8_t` is their type:  a whole number from `0` to
> `255`, exactly the size of one color number.  Copy it exactly.

`senseColor(red, green, blue)` works backward from what you're used to.
Usually you hand a method some numbers.  Here you hand it three empty boxes, and
it fills them in with what it sees.

`setPixelColor(6, red, green, blue)` lights pixel `6` with the three numbers the
sensor found.  Pixel `6` is straight across the ring from the eye, as far from
the sensor as a pixel can get.

> **Watch out.**  Type `int` in place of `uint8_t`, and Verify stops with a long
> message that starts:
>
> ```
> error: cannot bind non-const lvalue reference of type 'uint8_t&'
> ```
>
> All it means is *these boxes are the wrong type.*  `senseColor()` only takes
> `uint8_t` boxes.

Take the diffuser off the side of the ring with the eye, and Upload.

> **Check.**  Once a second, pixel `1` flashes red, green, and blue, very
> fast.  Then pixel `6` lights up in a color.

<!-- BOARD:  check on a real Classic.  The three flashes are certain from the library's code (a tenth of a second each);  what pixel 6 shows is a prediction. -->

You're watching the trick happen.  Those three flashes are the board asking,
*how much red comes back?  how much green?  how much blue?*

## Step 5 - Hold something up

**Build it.**  Hold something red right up against the eye, almost touching it.
A sticky note, a marker cap, a shirt sleeve.  Watch pixel `6`.

> **Check.**  Pixel `6` turns reddish.  It looks pale, though, more pink than
> red.

<!-- BOARD:  check on a real Classic. -->

Try something green, and something blue.  Then hold your red thing a few inches
away from the eye, and see what happens.

---

# Part Four - Washed out

The copy on pixel `6` looks paler than the real thing:  *washed out*.  The
board's own trick explains it.

## 2.6  Extra light

The sensor measures all the light that reaches it, and some of that light never
touched your red thing:

- The room's light.  The lights overhead and the window shine on the sensor the
  whole time.
- Light from pixel `1` that goes straight into the eye, sideways, without
  bouncing off anything.

That extra light gets added to all three readings, red, green, and blue alike.
Adding the same amount to all three pushes any color toward white.  That's
what *washed out* is:  a color with white mixed in.

You saw the opposite last meeting.  On a pixel, white is red, green, and blue
all the way up.  So a little white in everything makes every color paler.

## Step 6 - Turn the room down

Make a guess first:  in a darker spot, will the copy look more washed out, or
less?

**Build it.**  Hold your red thing against the eye again.  Then cup your other
hand around both of them, to block out the room's light.  Watch pixel `6`.

<!-- BOARD:  try this on a real Classic.  The chapter explains the mechanism and makes no prediction about how much it helps. -->

Less room light means less extra light in all three readings.  Whatever change
you see is the room's share of the washing out.

## Step 7 - Even out the brightness

Remember 2.4:  your eyes see `128` as nearly as bright as `255`.  The library
has a method that fixes that, called `gamma8()`.  It takes one color number and
hands back a new one, turned down to match the way your eyes see.

| You give `gamma8()` | It hands back |
|---|---|
| `255` | `255` |
| `192` | `122` |
| `128` | `42` |
| `64` | `7` |
| `32` | `1` |

`255` comes back as `255`, and everything below it comes down hard.

**Build it.**  Add three lines, between `senseColor()` and `setPixelColor()`:

```cpp
  CircuitPlayground.senseColor(red, green, blue);    // look, and fill them in
  red = CircuitPlayground.gamma8(red);               // even out the brightness
  green = CircuitPlayground.gamma8(green);
  blue = CircuitPlayground.gamma8(blue);
  CircuitPlayground.setPixelColor(6, red, green, blue);   // show it across the ring
```

`red = CircuitPlayground.gamma8(red);` reads the number in the `red` box, turns
it down, and puts the new number back in the same box.

Upload, and hold up your red thing again.

> **Check.**  The copy looks darker and stronger:  more red, less pink.

<!-- BOARD:  check on a real Classic. -->

The extra white came in as a medium amount of light in every reading, and
`gamma8()` turns medium amounts down the most.

## Your turn

**Your turn.**  Find out what your board sees well, and what it can't see.  Try
at least five things:  something bright, something dark, something shiny,
something white, and something black.  Which ones does pixel `6` copy best?
Which ones does it get wrong, and what does it show?

**Optional:**  show the sensed color on all ten pixels.  That's ten
`setPixelColor()` lines.  Pixel `1` can be one of them, because `clearPixels()`
turns everything off again before the next reading.

## 2.7  Hand it in

Hand in your `ColorSensor` sketch, and a video of three things held up to the
eye, with pixel `6` copying each one.  Say what each thing is as you hold it
up.

---

## Chapter summary

You started with the same three numbers you used all last quarter.  You end
knowing why they look different on a pixel, with a board that reads a color off
the world and copies it.

| You built | It's an example of |
|---|---|
| `setPixelColor(0, 255, 80, 80)` in `setup()` | a pixel keeps its color until you change it |
| Processing's colors, side by side | the board turning itself down, and `0, 0, 0` as no light |
| `setBrightness(255)` | turning the board back up, before any colors |
| brown with a bright neighbor | color depends on what's around it |
| `255`, `128`, `64`, `32` in a row | your eyes see brightness unevenly |
| `senseColor(red, green, blue)` | a **sensor**:  three flashes, three measurements |
| `uint8_t red, green, blue;` | three boxes, sized for one color number each |
| the copy on pixel `6` | extra light washing a color out toward white |
| `gamma8()` | turning the middle numbers down to match your eyes |

### New syntax in this chapter

| Syntax | Where you met it |
|---|---|
| `CircuitPlayground.setPixelColor(pixel, r, g, b)` | 2.1 |
| pixels numbered from `0` | 2.1 |
| `CircuitPlayground.setBrightness(0 to 255)` | Step 3 |
| `CircuitPlayground.clearPixels()` | 2.5 |
| `uint8_t`, and three variables in one line | 2.5 |
| `CircuitPlayground.senseColor(red, green, blue)` | 2.5 |
| `CircuitPlayground.gamma8(number)` | Step 7 |
| `red = ...(red)`, a box getting a new number | Step 7 |

### Vocabulary

**diffuser** -- paper or cloth over a light that spreads it into a soft glow.
(opening)

**light sensor** -- the part printed with an eye.  It measures how much light
reaches it.  (2.5)

**NeoPixel** -- one of the ten color lights in the ring:  a red, a green, and a
blue light packed together.  (2.1)

**sensor** -- a part that measures something about the world and turns it into
a number.  (2.5)

**washed out** -- a color with white mixed in, so it looks paler than it should.
(2.6)

### Check your understanding

1. You set a pixel to `100, 0, 0` right after `begin()`.  What number does the
   pixel get, and why?
2. Why does `setBrightness()` have to come before the colors?
3. On a screen, `0, 0, 0` is black.  What is it on a pixel?
4. Why does brown look orange on a pixel by itself?
5. The light sensor only measures how much light reaches it.  How does the board
   tell red from green with it?
6. Name two places the extra light comes from that washes out the copy.
7. `gamma8(128)` hands back `42`.  Why is that a better number for a pixel than
   `128`?

## What's next

So far the board does what your sketch says, the same way every time.  In
Chapter 3 you get a say while it runs:  two buttons and a switch, and a speaker
to make some noise when you press them.
