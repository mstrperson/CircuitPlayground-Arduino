# Chapter 2 plan - Color Is Weird

The reasoning behind [`chapter_02_color_is_weird.md`](../chapter_02_color_is_weird.md),
written while drafting it on 2026-12-11, for Jason to mark up.  Section 8 is
where feedback is most useful.

> **Shortened 2026-12-30.**  Jason:  the chapters should be shorter and follow the
> teacher's talks.  Each section now has the same number as its talk in
> [`lesson_02_color_is_weird.md`](../../lesson_02_color_is_weird/lesson_02_color_is_weird.md).  The section and Step
> numbers below are the first draft's.  Where they went:
>
> | First draft | Now |
> |---|---|
> | 2.1, Step 1 | 2.1 |
> | Step 2 | 2.2 |
> | 2.2, Step 3 | 2.3 |
> | 2.3, Step 4 | 2.4;  the bright orange neighbor is cut |
> | 2.4 | 2.5 |
> | Day 1's Your turn | 2.6 |
> | 2.5 | 2.7, 2.8 |
> | Step 5 | 2.8;  holding it farther away is cut |
> | 2.6, Step 6 | 2.9 |
> | Step 7 | 2.10 |
> | Day 2's Your turn, 2.7 | 2.11 |

> **Paths, 2026-12-31.**  2.6 and 2.11 are now five paths each, and every path has its
> own *Made It Mine* star.  Both days end with a five-minute hand-in and the four
> levels.  The **Ask Sparky** box moved from the opening to the end of each set of paths.
>
> | | Day 1, 2.6 | Day 2, 2.11 |
> |---|---|---|
> | makes something | Match your color | Change the color |
> | with a partner, no keyboard | Color by number | Be the sensor |
> | breaks something, or a puzzle | Two numbers, one color | Fool the sensor |
> | careful looking | Even steps | Color hunt |
> | builds toward a bigger program | Make it move | Red alarm |
>
> *Read from the board:*  at the default brightness it stores `13` and `24` as `1`, `25`
> and `36` as `2`, and `37` as `3`.  With nothing over the eye, `senseColor()` gave
> between about `70` and `130` for each color, changing from second to second (room
> light, probably flickering).  *Filmed:*  `hop()`.  *Tried by
> Jason:*  `RedAlarm` works.  Against a red laptop screen pixel `6` is dark, and white
> without `gamma8()`:  `lightSensor()` read `0` to `5`, and `senseColor()` about
> `10, 15, 15`, which is pixel `1`'s flash off the glass.  Trading red and blue
> turns red to blue, and `255 - red` turns it blue-green.  *Not tried yet:*  a plain green
> thing.

---

## 1.  Sources read

- `COURSE_PLAN.md`, section 3:  *Lesson 2, Day 1* and *Day 2*, with Jason's
  words on how he taught it last year.
- `lessons/last_year/README.md`, and last year's deck *2) Color Sensing*, through
  it.
- Technology Connections, *Brown; color is weird*, by title only.  The chapter
  says what the video argues in one paragraph (2.3) and leaves the showing to
  Jason.  He picked 0:00 to 0:57, 3:27 to 5:10, and 7:21 to 10:43 on
  2026-12-31, about six minutes.
- The `Adafruit_Circuit_Playground` library, 1.12.0:  `begin()`'s default
  brightness, `setPixelColor()`, `setBrightness()`, `clearPixels()`,
  `senseColor()`, and the gamma table.  **Most of what the chapter says about
  numbers comes from reading this code**, which makes it certain in a way the
  board's look isn't.

## 2.  The sort

| Change | Pile | Where |
|---|---|---|
| Pixel `0` in the blob's color, in `setup()` | **Built in class** | 2.1 |
| Find pixels `0` and `9` | **Built in class**, then **Your turn** | Step 1 |
| Five Processing colors, beside the Color Selector | **Built in class** | Step 2 |
| `setBrightness(255)`, with a diffuser | **Built in class** | Step 3 |
| The video | **Teacher**, on the projector | 2.3 |
| A bright neighbor for brown | **Built in class**, no prediction | Step 4 |
| Four reds at four brightnesses | **Built in class** | 2.4 |
| Match your own color | **Your turn** | Day 1 |
| A ten-pixel rainbow | **Optional** | Day 1 |
| `ColorSensor`:  read, copy to pixel `6` | **Built in class**, last year's deck | 2.5 |
| Hold things up | **Built in class** | Step 5 |
| A cupped hand | **Built in class**, no prediction | Step 6 |
| `gamma8()` | **Built in class**, last year's deck | Step 7 |
| What it sees well and badly | **Your turn**, last year's closing question | Day 2 |
| The copy on all ten pixels | **Optional** | Day 2 |

## 3.  The order, and why

Day 1 opens on the student's own expectation (the same numbers should make the
same color) and breaks it, with the board's own scaling first, because that half
is certain and has a fix students can type.  The video comes after
`setBrightness(255)`, so the color that's still wrong once the numbers arrive
whole is the eye's doing, and the video is the reason.  The uneven-brightness
step closes Day 1 because it sets up `gamma8()` on Day 2.

Day 2 follows last year's deck:  read, copy, ask what it sees well.  Two changes
from the deck:

- **One pixel, in place of the ring.**  Jason described the exercise as copying
  the color to *a different pixel*.  One pixel needs no `for` loop
  (`COURSE_PLAN.md`, 9.8), and the deck's `for` becomes an Optional of ten
  lines.
- **`gamma8()` comes with a reason.**  The deck added it to make colors *"a
  little better."*  Here it's the fix for Day 1's uneven brightness.

`setBrightness(255)` carries over to Day 2, because the copy is too dim to judge
at the default brightness.

## 4.  The discoveries

| Discovery | Answer | Source |
|---|---|---|
| Pixel `4`, `10, 10, 10`, is dark | `begin()` sets brightness `20`;  any number `12` or under becomes `0` | **found**, in the library's code |
| `setBrightness()` at the bottom of `setup()` leaves pixel `4` dark | brightness rescales colors already set;  `0` scales to `0` | **found**, in the library's code |
| Pixel `6` at `128` looks nearly as bright as `255` | eyes see brightness unevenly | `COURSE_PLAN.md`, Lesson 2 |
| Brown looks orange | brown needs a brighter neighbor | the video |
| Pixel `1` flashes red, green, blue once a second | that's `senseColor()` working, a tenth of a second per color | **found**, in the library's code |
| The copy is washed out | room light and pixel `1`'s sideways light add to all three readings | Jason, last year |
| Which pixel is `0`, and which way they count | to be filled in from a real board | |

PRIVATE NOTES, for Sparky.  `senseColor()` divides each raw reading (0 to 1023)
by 4 and caps it at 255;  it never subtracts the room's light, so a black object
in a bright room reads as a dim grey.  A diffuser over the eye bounces pixel
`1`'s light straight back into the sensor, which should wash everything out
badly:  the chapter tells students to take it off that side, and doesn't say
why, so a student who leaves it on has a discovery waiting.  Unchecked on a
board.

## 5.  Verification

**Compiled.**  `planning/verify_ch02.sh` builds every code state in the chapter,
including the mistake in the Watch out, checks the quoted `uint8_t` error, and
prints the brightness and `gamma8()` tables from the library's source.  All
pass, 2026-12-11.  The two full listings are `examples/Lesson02_ColorIsWeird`
(minus Steps 2 and 3) and `examples/Lesson02_ColorSensor` (minus Step 7), and
the script and a diff confirm both.

**Certain from the code, unchecked by eye:**  pixel `4` dark at the default
brightness, lit at `255`;  the Watch out's order;  the three flashes;  both
tables.

**Day 1 is checked on a real Classic**, by eye, under paper and tissue.  So is Day 2, with
red, pale blue, and teal things;  a true green hasn't been tried.  Checks about the board carry a `<!-- BOARD:  ... -->` comment.  `grep -n 'BOARD:'
chapter_02_color_is_weird.md` lists them.  The ones most likely to need
rewriting:

1. Step 2, **checked** under one sheet of printer paper:  yellow about right, brown
   orange, grey pale blue (the prediction was dim white), pixel `4` off.
2. 2.4, **checked:**  the brown looks orange, even beside full white.  2.5,
   **checked:**  `128` looks nearly as bright as `255`.
3. Step 5's *"more pink than red,"* **checked** with a shiny red object.  Step 7's
   *"more red, less pink,"* **checked:**  distinctly redder.

Step 6, cupping a hand around the red thing, made no difference anyone could see
with a shiny red object.  2.9 now says it may still look pink.

**Photos:**  `ch02_SideBySide.jpg`, five colors under paper, is taken.  More would
help:  the three flashes, and a copy beside the thing it copied.  Every photo of
the ring is taken with a diffuser on (`COURSE_PLAN.md`, *Diffusers*).

## 6.  Meetings

Two.  Parts One and Two are the first, Parts Three and Four the second, and each
meeting ends with its own Your turn and hand-in.  At 3,357 words it's short of
the Processing book's range for two meetings, 3,600 to 5,600.  That's on
purpose for now:  a meeting with a board in it spends more of its time on the
board and less on the page.  The room will say.

## 7.  What this chapter does differently

- **Two hand-ins**, one per meeting, each a sketch and a video.
- **Explorations with no Check**, Steps 4 and 6.  The Processing book always
  predicted.  These two can't be predicted honestly from the code.
- **A Watch out with a real compiler error** in place of a crash, for `int`
  boxes.

## 8.  Questions for Jason

1. **`setBrightness(255)`.**  Teaching it on Day 1, and keeping it on Day 2, is
   this draft's call, because the default makes everything too dim to compare.
   Last year's deck left the default alone.  Keep it?
2. **The no-prediction steps**, 4 and 6.  Fine as explorations, or does every
   step want a Check?
3. **The video's place.**  The chapter puts it after `setBrightness(255)`, as
   the explanation for what's still wrong.  Is that where you show it?  And
   which parts, for the lesson plan?
4. **The copy pixel.**  Pixel `6`, across from the eye, is this draft's choice.
   Did last year's class use a particular one?
5. **Day 2's hand-in** asks for three things on video, named aloud.  Right size?
