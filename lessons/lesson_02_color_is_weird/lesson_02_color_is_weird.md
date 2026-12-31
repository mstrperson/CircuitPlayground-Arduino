# Lesson 2 - Color Is Weird

Two 55-minute meetings.  Students follow along in
[Chapter 2](../chapters/chapter_02_color_is_weird.md).  How these plans work is
in [`teaching_order.md`](../teaching_order.md).

**By the end, every student can say:**

- Day 1:  "A pixel is red, green, and blue light.  Brown is dark orange, in a
  picture with brighter colors around it."
- Day 2:  "The sensor only measures how much light.  The board flashes red,
  green, and blue to work out the color."

---

# Day 1 - Same numbers, different light

**Before class**

- Diffusers for everyone.  Several layers of tissue work best:  the lights stay
  separate, even at full brightness.  One sheet of printer paper works too, but the
  bright ones run together.
- The *Brown; color is weird* video cued up.  **Timestamps:  Jason's to pick.**
  The plan leaves five minutes for it.
- Processing open on the projector, with **Tools → Color Selector** showing.

| Minutes | Section | What happens |
|---|---|---|
| 0 to 5 | Open | Review, and a prediction |
| 5 to 15 | 2.1 | A pixel is three lights |
| 15 to 21 | 2.2 | Processing's colors on the ring |
| 21 to 27 | 2.3 | The board turns itself down |
| 27 to 37 | 2.4 | Brown needs a picture, with the video |
| 37 to 41 | 2.5 | Your eyes aren't measuring tools |
| 41 to 50 | 2.6 | Match your own color |
| 50 to 55 | Close | Record the video, and upload to Canvas |

**Running late?**  Cut Talk 2.5 first.  If you do, spend a minute on it before
`gamma8()` on Day 2, which depends on it.

## Open

**Ask.**  "Which runs once, and which runs over and over?"

**Show.**  `150, 75, 0` in the Color Selector.  "What color is this?"  Brown.

**Ask.**  "If I send these same three numbers to my board, what will I see?"
Take a few predictions and write them where everyone can see them.

## Talk 2.1 - A pixel is three lights

**Say.**  "Each light in the ring is a **NeoPixel**.  It's three tiny lights
packed together:  red, green, and blue.  Your three numbers say how bright each
one is, and your eye does the mixing."

**Say.**  "There are ten, and they're numbered `0` to `9`.  We start counting at
zero."

**Everyone does.**  New sketch, saved as `ColorIsWeird`.  Type the starter in 2.1
together.  At the `setPixelColor(0, 255, 80, 80)` line, say what each number is:
"which pixel, then red, green, blue."

**Everyone does.**  Upload, then change the `0` to `9`, `1`, and `5` to find the
pixels.

**Say,** if someone asks why `loop()` is empty:  "A pixel keeps its color until
you change it, so telling it once is enough."

## Talk 2.2 - Processing's colors on the ring

**Everyone does.**  Add the four lines in 2.2:  yellow, brown, grey, and very
dark grey.  Diffuser on.  Upload.

**Ask.**  "Which ones look right?  Which look wrong?  Is one missing?"  Go back
to the predictions from the start of class.

**Say.**  "There are two reasons.  One is the board, and one is your eyes.  The
board first."

## Talk 2.3 - The board turns itself down

**Say.**  "`begin()` turns every pixel way down, to less than a tenth of what you
asked for.  You write `255`, and the pixel gets `20`.  You write `10`, and it
gets `0`.  That's why pixel 4 is dark."

**Say.**  "On a screen, `0, 0, 0` is black.  On a pixel, it's off.  There's no
such thing as a black light."

**Everyone does.**  Add `setBrightness(255)` right after `begin()`.  **Diffusers
on before anyone uploads.**

**Ask.**  "What happened to pixel 4?"  It lit up.  "And is brown brown yet?"
It should still look orange.

## Talk 2.4 - Brown needs a picture

**Say.**  "Now the numbers get there whole, and it's still orange.  So this part
is your eyes."

**Show.**  The video.

**Say,** right after it:  "Brown is dark orange with brighter things all around
it.  A screen always has something brighter nearby.  Our pixel is by itself.
Grey is the same trick:  dim white, next to something brighter."

**Everyone does.**  Make pixel `1` full white, `255, 255, 255`, beside the brown
on pixel `2`.  "Is it any browner?  Ask your neighbor."  It will still
look orange.  A screen's pixels are too small to see one at a time, so they blend
into one picture, and brown is a color inside a picture.  The ring is ten separate
lights with dark board between them, and the eye never joins them up.

## Talk 2.5 - Your eyes aren't measuring tools

**Show,** on your own board under a diffuser:  red at `255`, `128`, `64`, and
`32`, side by side, from 2.5.

**Ask.**  "`128` is half of `255`.  Does it look half as bright?"

**Say.**  "The pixel really is putting out half the light.  Your eyes are good at
telling dim lights apart, and bad at telling bright ones apart.  We'll use that
next time."

## Work 2.6 - Match your own color

**Say.**  "Take the color you gave your character last quarter.  Put it on a
pixel.  Change the numbers until it looks like the one on your screen, and write
down what it took."

**Ask, as you walk:**  "Which of the three numbers did you change first?  Why
that one?"

**Finished early:**  all ten pixels, a rainbow around the ring.

## Close

1. "What does a pixel do with `0, 0, 0`?"  (It's off.)
2. "Why did brown look orange?"  (Brown is dark orange with brighter
   colors all around it in a picture, and the ring isn't a picture.)
3. "What does `setBrightness(255)` do, and where does it go?"  (Turns the ring all
   the way up, right after `begin()`.)

**The hand-in** is the sketch and a video of the ring under a diffuser.  Students
record it and upload it to Canvas before they leave.  Ask the questions while the
videos upload.

**Say.**  "Today you sent colors to the board.  Next time the board looks at a
color and tells you what it sees."

---

# Day 2 - The board can see

**Before class**

- Things to hold up:  sticky notes or construction paper in red, green, and blue,
  and a few shiny, black, and white things.
- `examples/Lesson02_ColorSensor` on your own board.
- A piece of red paper at the front for 2.7.

| Minutes | Section | What happens |
|---|---|---|
| 0 to 4 | Open | Review, and the question |
| 4 to 11 | 2.7 | How a sensor that can't see color sees color |
| 11 to 28 | 2.8 | The sketch, typed together, then hold something up |
| 28 to 35 | 2.9 | Washed out |
| 35 to 41 | 2.10 | Even out the brightness, with `gamma8()` |
| 41 to 50 | 2.11 | What does it see well? |
| 50 to 55 | Close | Record the video, and upload to Canvas |

**Running late?**  Cut 2.10.  The sketch works without it, and the chapter
covers it.

## Open

**Ask.**  "What three lights are inside a pixel?"  You need red, green, and blue
fresh in the room for 2.7.

**Say.**  "Find the eye printed on your board.  That's a light **sensor**.  A
sensor measures something in the world and turns it into a number."

## Talk 2.7 - How a sensor that can't see color sees color

**Say.**  "This one measures *how much* light.  That's all.  So a bright red and a
bright green look the same to it.  How could you use it to find a color?"  Give
them half a minute with a neighbor.

**Say,** holding up the red paper:  "Here's the trick.  Shine red light on this,
and lots bounces back.  Shine green on it, and not much does.  Blue, not much.
Lots of red, a little green, a little blue.  That's a red thing."

**Say.**  "Pixel `1` is right beside the eye.  The board flashes it red, then
green, then blue, and measures each time.  Three flashes, three numbers."

**Before you go on.**  "If I hold up something blue, which flash bounces back the
most?"

## Talk 2.8 - The sketch, typed together

New sketch, saved as `ColorSensor`.  Type the listing in 2.8 together.  `setup()`
is Day 1's, so go quickly there and slow down in `loop()`.

| Type | Say |
|---|---|
| `CircuitPlayground.clearPixels();` | "All ten off, so the sensor sees only its own light." |
| `uint8_t red, green, blue;` | "Three empty boxes.  `uint8_t` means a number from `0` to `255`, the size of one color.  Copy it exactly." |
| `CircuitPlayground.senseColor(red, green, blue);` | "Look, and fill in the boxes." |
| `CircuitPlayground.setPixelColor(6, red, green, blue);` | "Show what's in the boxes, on the far side of the ring." |
| `delay(1000);` | "Leave it lit for one second." |

**Watch for** `int` in place of `uint8_t`.  The error starts `cannot bind
non-const lvalue reference`, and all it means is *wrong kind of box*.

**Everyone does.**  Take the diffuser off the side with the eye, and Upload.
Look for the three quick flashes on pixel `1`.

### Hold something up

**Everyone does.**  Something red, almost touching the eye.  Then green, then
blue.

**Watch for** things that aren't quite the color their owner says.  A teal thing is
some green and some blue, and it's harder to copy than a plain red or a pale blue.
Have a few plain-colored things ready to lend.

**Ask.**  "Is the copy as strong as the real thing?"  It should look paler.

## Talk 2.9 - Washed out

**Say.**  "That pale look is called **washed out**.  It's the color with white
mixed in.  Where would white come from?"

**Say,** after a guess or two:  "Some light gets in that never touched your red
thing.  The room's light.  And light from pixel `1` that goes sideways, straight
into the eye.  It adds to red, green, and blue all at once, and all three
together make white."

**Ask.**  "So what happens if we make it darker?"  Predict first.

**Everyone does.**  Cup a hand around the sensor and the object.  Compare.  Expect
little change:  with a shiny red thing, the copy was pink both ways.  Pixel `1`'s own
light still gets in.  That sets up `gamma8()`, where the change is easy to see.

## Talk 2.10 - Even out the brightness

**Say.**  "Last time, `128` looked nearly as bright as `255`.  `gamma8()` fixes
that.  Give it `255`, and it gives back `255`.  Give it `128`, and it gives back
`42`.  It pulls down the middle, and that pale extra light is in the middle."

**Everyone does.**  Add the three `gamma8` lines from 2.10.  At the first one,
say:  "Take the number out of the red box, turn it down, and put it back in the
red box."

**Ask.**  "Better, or worse?"

## Work 2.11 - What does it see well?

**Say.**  "Try at least five things.  Something bright, something dark, something
shiny, something white, something black.  Find one it gets right and one it gets
wrong."

**Ask, as you walk:**  "What did it show?  Which of the three numbers do you think
came out too big?"

**Finished early:**  the sensed color on all ten pixels, with ten lines.

**The hand-in** is the sketch and a video of three things held up to the eye, each one
named aloud.  Stop with five minutes left, so students can record it and upload it to
Canvas before they leave.

## Close

1. "What does the light sensor measure?"  (How much light.)
2. "Then how does it find a color?"  (Three flashes, three measurements.)
3. "Name one thing it got wrong, and why you think so."

**Say.**  "Next time you get buttons, and the board gets loud."

## Answers to Check your understanding

1. Off.  No light at all.
2. The board shrinks each color as you set it.  A small number is already `0` by
   the time a late `setBrightness()` turns it up.
3. Brown is dark orange with brighter colors all around it in a picture.  A pixel is
   one separate light, so you see the orange.
4. It flashes red, green, and blue, and measures what bounces back each time.
5. The room, and pixel `1`'s own light going sideways into the eye.

---

## To check on a real board

Every Check in this lesson was tried on a real Classic, on one Mac, by eye.  Colors
depend on the room and the diffuser, so look at your own board in your own room
before class.  Nobody has tried a plain green thing on Day 2 yet.
