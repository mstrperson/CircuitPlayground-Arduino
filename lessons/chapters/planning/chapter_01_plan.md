# Chapter 1 plan - Hello, Board!

The reasoning behind [`chapter_01_hello_board.md`](../chapter_01_hello_board.md),
written while drafting it on 2026-12-11, for Jason to mark up.  Section 8 is
where feedback is most useful.

> **Shortened 2026-12-30.**  Jason:  the chapters should be shorter and follow the
> teacher's talks.  Each section now has the same number as its talk in
> [`lesson_01_hello_board.md`](../../lesson_01_hello_board/lesson_01_hello_board.md).  The section and Step
> numbers below are the first draft's.  On 2026-12-31 the errors on purpose and the
> missing second `delay()` became paths in 1.6.  Where they went:
>
> | First draft | Now |
> |---|---|
> | 1.1, 1.2 | 1.1 |
> | 1.3, 1.6 | 1.2 |
> | 1.4, 1.5, Step 1 | 1.3, with the three errors as a table;  making them on purpose is a path in 1.6 |
> | Step 2 | 1.4 |
> | Steps 3, 4 | 1.5;  the `2000` blink is cut, and the missing second `delay()` is a path in 1.6 |
> | Step 5 | 1.6 |
> | 1.7 | 1.7 |

---

## 1.  Sources read

- `COURSE_PLAN.md`, this course's, sections 2 and 3.  **There is no lesson plan
  and no Canvas page yet.**  In the Processing book those were the source, and
  the chapter followed them.  Here the chapter came first, so the lesson plan
  and the Canvas page should be built from it, and Jason's corrections to this
  draft are the first record of the lesson.
- `../Processing-Sprite/lessons/chapters/BOOK_PLAN.md`, `PROCESS.md`, and
  `chapter_01_hello_blob.md`, the model:  its shape, marks, and register.
- `ClaudeWritingProject/style-guide/APPALACHIAN_ACADEMIC_STYLE.md` and
  `WRITING_COMMON_ERRORS.md`, in full.
- The `Adafruit_Circuit_Playground` library, 1.12.0, for everything the chapter
  says the board does:  `begin()`, `redLED()`, and the pin numbers.

## 2.  The sort

| Change | Pile | Where |
|---|---|---|
| Plug in, new sketch, save as `HelloBoard`, type the blink | **Built in class** | 1.2, 1.3 |
| Board and port | **Built in class** | 1.4 |
| Verify, Upload | **Built in class** | 1.5 |
| Three errors on purpose | **Built in class**, from the Processing book's Chapter 1 | Step 1 |
| The blink moved into `setup()` | **Built in class**, the twin of the Processing book's Step 1 | Step 2 |
| `delay()` at `100`, `2000`, `5`;  one `delay()` removed | **Built in class** | Step 3 |
| Unplug, and power it from a charger | **Built in class** | Step 4 |
| A blink pattern of your own | **Your turn** | Step 5 |
| Morse code | **Optional** | Step 5 |
| Hand in the sketch and a video | **Built in class** | 1.7 |

## 3.  The order, and why

Part One (the tour, the cable) before any code, so the cable trouble surfaces
before Upload does.  Type and upload before reading the code line by line, as
the Processing book's Chapter 1 does, so the sketch runs before anything is
explained.  The errors come first in Part Three, while the working sketch is
fresh, so every break has a known good to go back to.  The unplug step comes
last, because it's the payoff:  the board goes home running the student's code.

## 4.  The discoveries

Each one is set up and left to the student.  The answers are here, for Jason
and for Sparky.

| Discovery | Answer | Source |
|---|---|---|
| The blink in `setup()` blinks once and stops | `setup()` runs once;  an empty `loop()` does nothing, thousands of times a second | **found**, the twin of the Processing book's Step 1 |
| Delete the second `delay()`, and the light looks always on | it's off for a few microseconds per trip around `loop()` | **found** |
| `delay(5)` looks dim and steady | 100 blinks a second is past what eyes can follow | **found** |
| The board blinks from a charger | the program lives on the board | `COURSE_PLAN.md`, *What's new* |

PRIVATE NOTES, for Sparky:  a student who forgets `begin()` will probably see the
red LED glow very faintly, or not at all.  `begin()` is what sets pin 13 as an
output (`Adafruit_CircuitPlayground.cpp`);  without it, `digitalWrite(13, HIGH)`
on this chip only turns on a weak internal pull-up.  Unchecked on a board, and
left out of the chapter until it is.

## 5.  Verification

**Compiled.**  `planning/verify_ch01.sh` builds every code state in the chapter
and checks every quoted error, against the native toolchain.  All pass,
2026-12-11.  The listing in 1.3 is `examples/Lesson01_HelloBoard`, byte for
byte.

**The error messages are GCC 9's.**  Students on Rosetta get GCC 7 this year
(`COURSE_PLAN.md`, section 1, item 5).  The text of these three is likely the
same, but GCC 7 may report the missing semicolon on the line after.  The chapter
avoids saying which line is highlighted, and says to look at the line above.
Check all three on a student laptop.

**Checked on a real Classic, on Jason's Mac (IDE 2.3.11):**  the board and port steps
in 1.3, *Done compiling.*, *Done uploading.*, the half-second blink, and the
two pictures.  On camera:  the `100` blink, S-O-S, and the light that never goes dark
with the second `delay()` gone.  The `setup()` sketch goes dark for good, but its one
blink runs into the red glow of the upload.  Unplugging the board and plugging it back in
shows the blink by itself, and 1.4 has students do that.  By eye, `delay(5)` looks
steady, and dimmer only next to a light that's fully on.

**Not checked yet.**  Checks about the board carry a `<!-- BOARD:  ... -->` comment.  `grep -n
'BOARD:' chapter_01_hello_board.md` lists them all:

1. the board and port steps again, with the board packages Jamf installs
2. blinking from a phone charger

## 6.  Meetings

One.  At 2,895 words, code and comments included, it's at the top of the
Processing book's 1,800 to 2,800 for one meeting.  The tour table in 1.1 and
the hand-in section are the first things to cut if it runs long in the room.

## 7.  What this chapter does differently from the Processing book

- **No Today's example box.**  The Processing book opened each lesson's example
  from **File → Examples → Contributed Libraries → SpriteGame**.  This course
  has no library of its own, so the examples in `examples/` have no place in
  that menu yet.  Question 8.3.
- **Photo, in place of Screenshot**, for the boxes that show the board.  The same
  box, the same build.
- **The hand-in includes a video**, which no Processing chapter had.
- Appendix 1 is promised in 1.7 and isn't written:  SketchZipper for Arduino and
  a Photo Booth section both have to exist first (`COURSE_PLAN.md`, section 8).
- The Ask Sparky box's three questions have to match the Lesson 1 Canvas page's
  `flintHint` and the Sparky prompt, once those exist.

## 8.  Questions for Jason

1. **The tour table in 1.1.**  It promises a chapter for every part.  Worth
   keeping as a map, or too much on day one?
2. **The circuit Aside in 1.6.**  *Circuit*, *current*, and *ground*, in one
   short box, on the first day.  Is that the right dose and the right place, per
   9.2's *"don't go too deep"*?
3. **Today's example.**  Should the lesson examples be installed on student
   laptops, by Jamf, into the Arduino sketchbook, so a Today's example box can
   point at them?  Or leave the box out of this book?
4. **Board and port.**  Which board packages does Jamf install?  If both
   Arduino's and Adafruit's are there, **Adafruit Circuit Playground** appears
   twice in **Tools → Board**, and the chapter should say which one.
   **Answered:**  Adafruit's.  It uses Arduino's core and uploader, so both are
   installed, and the chapter says **Adafruit Circuit Playground Classic**.
