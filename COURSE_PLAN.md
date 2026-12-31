# Course Plan - Electronics with the Circuit Playground

The decisions behind the second quarter, made before any lesson is written, so
eleven lessons don't each make them separately.  Started 2026-12-11 by Claude,
for Jason to mark up.  Updated the same day with Jason's first answers:  the
board, the order, the kit, and the hand-in, and with section 1, which is a
deadline.  Section 9, the open questions, is
where feedback is worth most.

This is the twin of `../Processing-Sprite/lessons/chapters/BOOK_PLAN.md`, the
first quarter's plan.  Same students, same style, and the same pipeline:  a
lesson plan, then a Canvas page, a Sparky prompt, and a book chapter built from
it.  Where this file doesn't settle something, the Processing book's answer
holds until Jason says otherwise.

---

## 1.  Before next year:  the compiler

**This quarter's tools stop working with the next macOS.**  Jason, 2026-12-11:
it drops Intel support entirely, and Rosetta with it.  The Classic can only
be programmed on a Mac through Rosetta today, so the course has to move to
native tools before the students' laptops take that update.

What's Intel-only, checked 2026-12-11 against Arduino's live board index:

| Tool | Job | Mac build |
|---|---|---|
| Arduino IDE 2.3.11, and its `arduino-cli` 1.6.0 | the editor, and the build driver | **native** (arm64) |
| `avr-gcc` 7.3.0-atmel3.6.1-arduino7 | compiles every Classic sketch | **Intel only** |
| `avrdude` 8.0.0-arduino1 | uploads to the Classic | **Intel only** |
| `arduinoOTA` 1.3.0 | uploads over Wi-Fi;  the Classic doesn't use it | Intel only |

The newest `arduino:avr` core, 1.8.8, still depends on those two.  No version of
`avr-gcc` or `avrdude` that Arduino has ever listed for the Mac is native.  The
only native Mac tool in the index is `bossac`, the Express's uploader, and the
Express's compiler is Intel-only too, so changing boards doesn't get around it.

The ways through, best first:

1. **Arduino ships native `avr-gcc` and `avrdude`.**  Nothing to do but watch
   for an `arduino:avr` update whose tools list `arm64-apple-darwin`, and push
   it with Jamf.  Not something to count on.
2. **Native tools from Homebrew, wired into the IDE.**  `avrdude` is in
   Homebrew, and `avr-gcc` is in the `osx-cross/avr` tap, both built for Apple
   Silicon.  A `platform.local.txt` beside the core points `compiler.path` and
   `tools.avrdude.path` at them, and the IDE uses them without knowing.  It
   all goes out through Jamf, the same as Rosetta does now.  It's the plan to
   test, because it doesn't depend on anyone else.
3. **A different board, or a different language.**  The last resort:  it
   changes every lesson, and the Classic doesn't run CircuitPython or MakeCode.

**The test bench is this Mac.**  Jason's own Mac has no Rosetta, so a sketch
that compiles and uploads on it is proof the native tools work.  The test:
`tools/verify.sh build`, then `upload` to a real Classic, then `serial`, all
with Rosetta absent.

**Apple's own dates, checked 2026-12-31.**  Rosetta works through macOS 27.  In
macOS 28 it's left only for some older games
(<https://support.apple.com/en-us/102527>).  So a student laptop on macOS 28 can't
build a Classic sketch without the native tools below.

### Way 2, done on Jason's Mac, 2026-12-11

`tools/native_toolchain.sh` does all of it, and can be run again safely.  What it
installs:

> Note from Jason:  Can we build this into a package with an install script that I can deploy with Jamf Pro?

| Tool | Native version | From |
|---|---|---|
| `avr-gcc` | 9.5.0 (`avr-gcc@9`, the tap's default, the nearest to Arduino's 7.3) | Homebrew, `osx-cross/avr`.  Only `avr-gcc@9` and `avr-binutils` trusted, not the whole tap |
| `avrdude` | 8.3 | Homebrew core |
| `ctags` | 5.8-arduino12 | Arduino's own arm64 build, checksum checked.  A third Intel-only tool turned up:  IDE 2.3.11 pins the Intel-only 5.8-arduino11, which reads every `.ino` before it compiles |

| Check | Result |
|---|---|
| Two test sketches compile, with no Rosetta on the Mac | **yes**:  every call on the board's object used so far, `readCap()` included |
| A compile error comes through | **yes**, but GCC 9 prints an extra line with the fix (below) |
| `avrdude` knows the Classic's `avr109` uploader | **yes** |
| Upload to a real Classic, and `verify.sh serial` | **not yet**:  no board was plugged in |

The error, with a `;` left off:

```
Oops.ino:2:41: error: expected ';' before '}' token
    2 | void setup() { CircuitPlayground.begin() }
      |                                         ^~
      |                                         ;
```

**What's left before Jamf:**

1. **Upload to a real board.**  Plug in a Classic, then `tools/verify.sh upload`
   and `serial`.
2. **The Arduino IDE itself.**  Verify and Upload in the IDE use the same
   `arduino-cli` and the same overrides, so they should work.  Click through
   once to be sure.
3. **Core updates break it.**  The overrides live inside each core's version
   folder (`arduino:avr` 1.8.7, `adafruit:avr` 1.4.15).  The IDE already offers
   `arduino:avr` 1.8.8, and accepting it brings back the Intel tools.  On the
   students' laptops, pin the core versions, or re-run the script after any update.
4. **Homebrew on the students' laptops.**  The script assumes Homebrew.  If the
   laptops shouldn't have it, Jamf can ship the three tools as a package into
   `~/Library/Arduino15/packages` instead, and the overrides point there.
5. **Which compiler do the lessons quote?**  The students' laptops run GCC 7.3 under
   Rosetta this year, and GCC 9.5 natively next year, and their error messages
   differ a little.  The lessons should quote the one students will see.

**Deadline:**  before the students' laptops get the macOS that drops Rosetta, and before
the second quarter of the 2027-28 school year at the latest.

---

## 2.  The course

| Question | Answer |
|---|---|
| Who is the audience? | The same sixth graders, 11 and 12, now one quarter of Processing behind them |
| The class | Coding for Embedded Systems, second quarter.  Meets 2 of every 7 class days |
| When | The school's third quarter, starting about a month after 2026-12-11:  mid-January 2027.  The first run of these lessons |
| How many meetings? | Eleven 55-minute periods, the standard for a semester of Lower School STEM (Jason, 9.1) |
| The board | **Circuit Playground Classic** (Jason, 2026-12-11).  Board setting:  **Adafruit Circuit Playground**, `adafruit:avr:circuitplay32u4cat` |
| The kit | **Just the board**, plus paper, tissue paper, or gauzy material to diffuse the pixels.  Each student has their own board, and it goes home with them (Jason, 2026-12-11) |
| The computers | Each student's own 1:1 Mac laptop, a MacBook Neo (Jason, 2026-12-31), managed with Jamf.  Two USB-C ports on the left:  the back one, by the hinge, is USB 3 and runs a display;  the front one is USB 2.  Both charge and both carry data (<https://support.apple.com/en-us/109523>) |
| The software | Arduino IDE 2.x and Adafruit's `Adafruit_CircuitPlayground` library, as it is:  no helper library of our own (Jason, 9.5).  Students' 1:1 laptops get Rosetta from Jamf, which the Classic's compiler needs, until section 1 is done |
| The bar for a core lesson | What *every* sixth grader can be expected to do.  Anything past that is a bonus lesson |
| The hand-in | **The code, and a video of the board doing something** (Jason, 2026-12-11).  Section 8 |
| Homework | **None** (Jason, 2026-12-31).  When there's something to turn in, the last five minutes of class are for recording the video and uploading everything to Canvas |
| The levels | The Processing quarter's four, in every chapter:  Getting Started, Got It Working, **Made It Mine** (the goal for everyone), and Went Beyond.  Each path has its own way to get to Made It Mine (Jason, 2026-12-31) |
| A book? | **Yes**, the same textbook treatment as the first quarter, built from the lessons:  *"I found that very helpful"* (Jason, 9.6) |

### The shape of the quarter

Jason, 2026-12-11:  start with just the board, play with the LEDs and sensors
on it, play with sound, and bring in the capacitive touch pads as inputs toward
the end.  Nothing gets wired to the board in the core lessons, so every lesson
works the same at home as in class.

### How it's taught

Jason, 2026-12-30:  *"think about this book as a significantly more direct
teaching than the Processing-Sprite book,"* with *"more guidance for order and
topics for the teacher to talk about in each lesson."*

- **The teacher leads.**  Each meeting is three to five short talks in a set
  order.  Each talk explains one idea, and then the whole class does it
  together.  Work time comes after.
- **The teacher's order is written down.**  `lessons/teaching_order.md` has it
  for the whole quarter, and each lesson's plan, in `lessons/lesson_0N_*/`, has
  it in full:  the minutes, the idea behind each section, what to be ready for,
  and what to cut when time runs short.
- **Predict, run, explain.**  Students still make a guess first.  Then the
  teacher gives the answer in the same talk.  This replaces the Processing
  book's habit of setting up a discovery and leaving it.
- **The lesson plan comes first,** and the chapter follows its order, section for
  section.  Talk 1.4 teaches section 1.4.
- **Two books.**  A student version and a teacher version (Jason, 2026-12-30),
  built from the same files.  The plan is `lessons/chapters/EDITIONS_PLAN.md`.
- **Several paths in every lesson,** for a wide range of ability and maturity.
  Everyone gets the one big idea, and then students choose where to take it.

### What carries over from Processing

The first quarter did a lot of this quarter's work already.  Each lesson should
point back to it rather than teach it again.

| Processing | Arduino | Where it's first used here |
|---|---|---|
| `setup()` runs once, `draw()` runs forever | `setup()` runs once, `loop()` runs forever | Lesson 1:  the first thing they'll notice |
| an object, and a method called with a dot | `CircuitPlayground.redLED(true)` | Lesson 1.  There's one object, and it's the board |
| `color(255, 80, 80)` and the RGB space | `setPixelColor(n, 255, 80, 80)`, the same three numbers.  They don't look the same, and that's Lesson 2 | Lesson 2 |
| `if`, from Chapter 6 | `if (CircuitPlayground.leftButton())` | Lesson 3 |
| `random()`, from Chapter 3 | `random()` works almost the same, but only gives whole numbers | wherever it's first needed |

### What's new

- **The program runs somewhere else.**  Upload is a new step between writing
  and running, and the board keeps the last program after it's unplugged.
  That's why it's worth taking home.
- **Time.**  `draw()` ran 60 times a second on its own.  `loop()` runs as fast
  as it can, and `delay()` is how you slow it down.  `playTone()` stops
  everything until the note ends, which students will find (Lesson 3).
- **Sensors give numbers.**  The light sensor, the thermometer, the
  microphone, the accelerometer, and the touch pads all return a number, and
  the Serial Plotter shows it changing.
- **Electronics.**  What's on the board, and what each part turns into a
  number or turns a number into.  Touch is where the student becomes part of
  the circuit.  Jason (9.2):  *"Include vocabulary, but don't go too deep.  No
  math expected."*  So *circuit*, *current*, *voltage*, and *ground* come in as
  words with a plain meaning, each where a lesson needs it, and never as a
  formula.

### What the Classic has, and doesn't

Written so nobody plans a lesson around the Express by mistake.

| Part | On the Classic | The call |
|---|---|---|
| Ten NeoPixels | yes | `setPixelColor()`, `clearPixels()`, `setBrightness()`, `colorWheel()` |
| Red LED by the USB port | yes | `redLED(true)` |
| Two buttons and the slide switch | yes | `leftButton()`, `rightButton()`, `slideSwitch()` |
| Speaker | yes, a small one | `playTone(freq, ms)` |
| Light sensor | yes | `lightSensor()` |
| Thermometer | yes | `temperature()`, `temperatureF()` |
| Microphone | yes | `soundSensor()` |
| Accelerometer | yes | `motionX()`, `motionY()`, `motionZ()` |
| Touch pads | yes:  pads #0, #1, #2, #3, #6, #9, #10, #12 | `readCap(pad)` |
| Infrared | **no**, Express only | |
| Pads labeled A1 to A7 | **no**, the Express's labels | |

The Classic's chip has 2.5 KB of memory, so long lists of notes or colors may
not fit.  That'll show up in the bonus lessons first.

---

## 3.  The lessons, fifth draft

Two changes from how Jason taught it last year (2026-12-11).  Color sensing came
*with* learning about color, so it's Lesson 2's second meeting.  And touch runs
more than one day:  *"Once they can do something with touch, then many kids
want to make sounds,"* so touch's second meeting brings in music notes.  To stay
at eleven meetings, the buttons and the first sounds share Lesson 3
(question 9.12).  Last year's two decks are in `lessons/last_year/`.  Still a
draft to argue with.

| # | Title | Meetings | The one new idea | On the board | Jason's material |
|---|---|---|---|---|---|
| 1 | Hello, Board | 1 | upload, `loop()`, and `delay()` | blink the red LED | |
| 2 | Color Is Weird | 2 | Day 1:  colors made of light, and why they don't match the screen.  Day 2:  a sensor that makes its own light, `senseColor()` | Day 1:  Processing's colors on a pixel, beside the screen.  Day 2:  read a color, and reproduce it on a different pixel | the Technology Connections video;  **2) Color Sensing** |
| 3 | Press Play | 1 | the buttons, and the speaker:  `playTone()` with a number | a doorbell:  press a button, hear a beep.  `if`, from Chapter 6 | |
| 4 | Read the Room | 1 | sensors return numbers;  the Serial Plotter | light, temperature, and sound level | |
| 5 | Touch | 2 | Day 1:  capacitive touch, you're part of the circuit.  Day 2:  notes with names, `#define` | Day 1:  find a threshold, then a pad that beeps.  Day 2:  a touch instrument that plays real notes | **4) Capacitive Touch** |
| 6 | Build Your Gadget | 3 | putting it together | the student's choice, ending in the video | |
| -- | Flex day | 1 | | | |

Still ten meetings, and the eleventh is the flex day.  The accelerometer stays
a bonus lesson:  Jason's own list of what this quarter plays with is LEDs,
sensors, sound, and touch.

**Unit 1 - Light and Sound** is Lessons 1 to 3.  **Unit 2 - The Board
Listens** is 4 to 6:  the sensors, touch and music, and the project.

### Lesson 2, Day 1:  color is weird

Students have spent a quarter on RGB in Processing, and the same numbers on a
NeoPixel look *"somehow mysteriously different"* (Jason, 2026-12-11).  The
lesson makes that the puzzle:  type your favorite Processing colors into a pixel
and compare.  Jason shows parts of Technology Connections' *Brown; color is
weird* (<https://www.youtube.com/watch?v=wh4aWZRtTwU>).  Its point, that brown
is dark orange seen next to something brighter, is the NeoPixel's problem
exactly:  a single pixel has nothing beside it.  Which parts of the video to
show is Jason's:  0:00 to 0:57, 3:27 to 5:10, and 7:21 to 10:43 (2026-12-31).

What students should find, every one to be checked on a real board before a
lesson says it:

- **Brown, gray, and other dark colors don't exist on a pixel.**  They come
  out as dim orange, dim white.  On a screen, the colors around them make them
  brown and gray.
- **Black is off.**  `0, 0, 0` isn't a color on a pixel;  it's no light.
- **Brightness isn't even.**  The low numbers change a lot, and the high ones
  hardly at all:  128 doesn't look half as bright as 255.  That's what
  `gamma8()` fixes.
- **White isn't quite white**, and a pixel is too bright to look at up close.

**Diffusers.**  Jason already does this (2026-12-11):  plain paper, tissue
paper, or gauzy material over the ring, so the colors can be seen and
compared.  It belongs in Lesson 2's materials list and its steps, and in every
photo of the ring in the book, so the pictures look like what students see.
It's the one thing besides the board that the core lessons use.

### Lesson 2, Day 2:  a sensor that makes its own light

Jason, 2026-12-11:  last year this was *"an exploration of that color sensor
because it provides its own light source from the same part of the board that
does the sensing, the color it reads tends to get washed out.  The example was
to have it read a color, and then try to reproduce that color on a different
neo-pixel."*

How `senseColor()` works, read from the library's source
(`Adafruit_CircuitPlayground.cpp`), which is the electronics of the lesson:

- The light sensor only measures **how much** light, not what color.  So the
  board asks three times:  it turns pixel #1, beside the sensor, full red, and
  measures;  full green, and measures;  full blue, and measures.  Then it turns
  pixel #1 off.
- Each measurement, 0 to 1023, is divided by 4 to make 0 to 255, the numbers
  students know.
- Nothing subtracts the room's light, or the light that goes straight from
  pixel #1 into the sensor without touching the object.  Both add to all three
  numbers at once, and adding the same amount to red, green, and blue is what
  makes a color washed out, toward white.  That's the *"washed out"* students
  see, and why.
- `senseColor()` doesn't touch any other pixel.  If the pixel showing the copy
  is still lit during the next reading, its light gets measured too.  Last
  year's deck clears the pixels first for this reason.  A discovery to set up,
  after checking it on a board.

**Reproducing on one pixel** keeps the core lesson to `setPixelColor()`, which
students know from Day 1, and needs no `for` loop.  Lighting the whole ring in
the color, the way last year's deck did it, becomes a Make It Yours or part of
Bonus A (question 9.8).

**Day 2 needs two decisions.**

- **`byte`, in place of `uint8_t`** (Jason, 2026-12-31).  `senseColor()` only accepts
  variables of type `uint8_t`, which is no word to put in front of a sixth grader.
  Arduino's own `byte` is the same type (`typedef uint8_t byte;` in `Arduino.h`), builds
  the identical program, and was run on a real Classic.  `int` still stops on an error
  that says `uint8_t`, so the Watch out explains the word once.
- **By hand or by code?**  Reproducing the color can mean the code copies it
  (`setPixelColor(6, red, green, blue)`), or the student reads the numbers and
  then tunes a pixel by hand until it matches the real object.  The second is
  more of an exploration, and it needs the Serial Monitor, which would then
  arrive in Lesson 2 instead of Lesson 4 (question 9.11).

### Lesson 5, Day 1:  touch

Touch is where `readCap()` meets Lesson 4's numbers:  every board, every
finger, and every room gives a different number, so students find their own
threshold instead of copying one.  Last year's deck does exactly this, and
says why the numbers drift:  temperature, humidity, damp skin, metal nearby.
That's a discovery to set up and not give away.  Day 1 ends with a pad that
plays a tone, the way last year's deck does.

### Lesson 5, Day 2:  notes with names

Jason, 2026-12-11:  once a pad can play a tone, *"many kids want to make
sounds.  so we introduce music notes and use `#define` ... for the constant
values."*  So `playTone(440, 200)` becomes `playTone(A4, 200)`, with the names
at the top of the sketch:

```
#define C4 262
#define D4 294
#define E4 330
#define F4 349
#define G4 392
#define A4 440
```

`#define` is new syntax:  Processing never had it.  The lesson explains it in
one line:  *"before the code is built, every `A4` is swapped for `440`."*  The
order is name, then value.  Backward, `#define 440 A4` stops the build with
`error: macro names must be identifiers` (checked 2026-12-11, GCC 9).  The
list above, with two pads playing `C4` and `A4`, builds.

**Checked 2026-12-11, and something for Sparky.**  On the Classic, `A0` to
`A11` are already names:  the board's analog pins.  Adafruit's library uses
them for the board's own parts (`A4` the microphone, `A5` the light sensor,
`A0` the thermometer).  So `#define A4 440` gives an old name a new meaning.
It's safe in the core lessons:  a sketch with `#define A4 440`, put before the
`#include` and after it, builds to the byte-identical program as one with
`#define NOTE_A4 440`, and the microphone and light sensor read their own pins.
Where it bites is a sketch that uses a pin by name:  `analogRead(A5)` after
`#define A5 880` builds without a word and reads a pin that doesn't exist.  No
core lesson does that, but a student exploring might, and Sparky should know.
Putting the `#define` lines after the `#include` is the safer habit, and the
lesson should model it.

The names are the standard ones, scientific pitch:  `C4` is middle C, 262,
and `A4` is 440 (Jason, 9.13).

### Bonus lessons, sketched

All of them use just the board.

| | Title | The one new idea |
|---|---|---|
| A | Light Show | `for` loops over the pixels (the Processing quarter's Bonus D, again).  Lights the whole ring in the sensed color |
| B | Write a Song | a list of notes, played in a loop |
| C | Tilt and Shake | the accelerometer, and `map()`:  tilt the board to change color or pitch |
| D | Theremin | the light sensor or the accelerometer, `map()`ped to a pitch |
| E | Touch Anything | clip foil, fruit, or a drawing to the pads (question 9.9) |

---

## 4.  The pieces, and where they live

**Drafted so far, 2026-12-11:**  Chapters 1 and 2, in `lessons/chapters/`, with
their plans and verification scripts in `lessons/chapters/planning/`, and their
sketches in `examples/`.  Every line of code is compiled.  Nothing has been run
on a board yet:  `grep -rn 'BOARD:' lessons/chapters` lists what to check.

The layout copies Processing-Sprite's, so its tools and its PROCESS.md carry
over with a few changes.

| Piece | Where | Its Processing twin |
|---|---|---|
| This plan | `COURSE_PLAN.md` | `lessons/chapters/BOOK_PLAN.md` |
| The teacher's order of topics, all six lessons | `lessons/teaching_order.md` | none |
| Lesson plans | `lessons/lesson_0N_*/` | the same |
| Starter and finished sketches | `examples/Lesson0N_*/Lesson0N_*.ino` | `examples/Lessons/` |
| Canvas pages | `lessons/canvas_import/` | the same, and `build_canvas_html.ps1` should work nearly as is |
| Sparky prompts | `lessons/flint/` | the same files, with a smaller job and rules of its own (section 7) |
| The book | `lessons/chapters/` | the same |
| Compile, upload, read the Serial Monitor | `tools/verify.sh` | `lessons/chapters/tools/verify.sh` |

---

## 5.  Verifying the code

Processing's rule holds:  every line of code in a lesson is real, and every
Check was run.  Here that's split in two, because a machine can only do half of
it.

- **That it compiles.**  `tools/verify.sh build <sketch>` uses the
  `arduino-cli` inside the Arduino IDE, so it runs the same compiler students
  run.  Every error message a lesson quotes comes from it.  The Classic's
  compiler, `avr-gcc`, is Intel-only, so the Mac that runs this needs Rosetta,
  the same as the students' laptops, until section 1 is done.  Jason's own Mac has no
  Rosetta, which makes it the test bench for section 1.
- **What the board does.**  No machine can watch a NeoPixel.  Every Check about
  the board is run on a real board, by hand or with `tools/verify.sh upload`,
  and the photo beside it is that board.  `tools/verify.sh serial` captures
  the Serial Monitor, so Checks about numbers can be verified the way
  Processing's were.

---

## 6.  The video

The video is the hand-in that shows the work, so it needs the same care
Appendix 1 gave saving and zipping:  a help page, steps, and pictures.  How
students record it is settled (Jason, 9.4):  **Photo Booth, on their own 1:1
laptop**, holding the board up to the camera, in the last five
minutes of class.  The help page and its screenshots come from Photo Booth
on Jason's Mac, the way Appendix 1's came from Processing.

What makes a good video goes on every assignment's rubric:  short, the board
filling the frame, and one action shown with its result ("I press the left
button, and it plays the doorbell").

---

## 7.  What changes for Sparky

**Sparky is an adjunct to class, and not the class itself** (Jason, 2026-12-31).  *"Sparky
should help guide students and encourage them to try new ideas, but not replace the
inclass work."*  This course is the next step in Jason's work on AI in the
classroom, and it's the reason for the more direct teaching.

So this course has its own rules, `lessons/flint/src/sparky_rules.md`, in place of the
first quarter's.  What changed:

| | Processing | Here |
|---|---|---|
| When students use it | from the start of the lesson | after the talks, on a path |
| Its first move | help with what's asked | ask what they're making, and what they've tried |
| Code | blanks first, and the whole thing when asked again | one to three lines at a time;  finished only after they've run something |
| A whole sketch | for a student who missed class, or asks for it | the starter code, always, on the first ask.  A student's own lost code, when they can say what it did.  Otherwise no |
| "I don't know what to do" | gives the steps | one sentence of the book at a time, and then the teacher |
| The **Ask Sparky** box | near the start of the chapter | at the end of *Pick a path* |

What carries over:  say "I'm not sure" when it isn't, only call something a bug when it
can quote the line, use only words the class knows, change approach after two tries, and
always offer a next step in place of a flat no.

**Starter code and lost code** (Jason, 2026-12-31):  *"A student may always request the
entirety of Starter Code.  And they should be able to get back code that they have
already demonstrated writing themselves (that may not be possible for Sparky to
distinguish though, and that is the frustrating part)."*  Sparky can see only its own
conversation, so its test is the course's test:  can the student say what the code
does?  When it can't tell, it trusts the student.

**A section without Sparky** runs alongside this one again this quarter.  Its teacher uses
his own materials for now, so there's no separate version of this book to build.  If
that changes, Sparky is in one box in each chapter, and in the teacher's part.

Lesson 1's prompt is written and hasn't been tried in Flint.  `lessons/flint/build_helpers.ps1`
puts the rules into each lesson's prompt, in `lessons/flint/helpers/`.

What a Sparky has to know about the Classic:

- No line in the **Select Board** box says `usbmodem`.  Usually the cable:  some USB cables
  carry power only, and a cable from home is the first suspect.
- Upload fails, or hangs.  Press the reset button once.  The red LED pulses
  while the board waits for a program, for about eight seconds, and the upload
  goes through then.  (The double press is for the Express.  Sparky should
  never suggest it.)
- "It uploaded, but nothing happened."  `CircuitPlayground.begin()` is missing
  from `setup()`.
- The wrong board is chosen, or the box says "Unconfirmed board."  With both
  Arduino's and Adafruit's board packages installed, the IDE sees the Classic
  and doesn't name it.  Pick the `usbmodem` line, then **Adafruit Circuit
  Playground Classic**.
- At home:  the board runs on USB power or a battery pack, and nothing else
  gets connected to it.

---

## 8.  Handing in

Two things for every assignment:  the code and the video.  Both go to Canvas in the
last five minutes of class, because there's no homework.

**SketchZipper can wait** (Jason, 2026-12-31):  *"it is less important here since we
don't need multiple tabs in Arduino right away if ever."*  A sketch with one tab is one
`.ino` file, so students upload that file.  The changes below are still worth making,
but no lesson waits on them.

**The code.**  Processing's hand-in is SketchZipper, which puts a zip on the
Desktop.  It only reads Processing's sketchbook and only counts a folder as a
sketch if it holds a `.pde` file (`examples/SketchZipper/SketchZipper.pde`,
`findSketchbook()` and the `.pde` check).  An Arduino sketch is a folder with
an `.ino` file in `~/Documents/Arduino`.  Teaching SketchZipper to read both
folders means students hand in the same way all year.

Jason (9.3):  *"Yes, we should update SketchZipper to be able to select a folder
to look in and to be able to search for Arduino files as well."*  So, two
changes to SketchZipper, in `../Processing-Sprite`:

- **Choose a folder.**  A button to pick the folder it lists, beside the
  sketchbook it finds on its own.
- **Arduino sketches.**  A folder with an `.ino` file counts as a sketch, the
  same as one with a `.pde`, and `~/Documents/Arduino` is a folder it knows to
  look in.

Appendix 1 and the Canvas help page will need new steps and screenshots for
it.

**The video.**  A separate file upload on the same Canvas assignment.  Section 6.

---

## 9.  Open questions for Jason

1. **Eleven meetings again?**  And is the meeting still 55 minutes?
   > Yes this is the standard for a Semester of Lower School STEM
2. **How much electronics vocabulary?**  With just the board, the electronics
   is in what the parts do:  an LED, a sensor, a speaker, and touch.  Do the
   words *circuit*, *current*, *voltage*, and *ground* come in, and where?
   Lesson 5, Touch, is the natural place.
   > Include vocabulary, but don't go too deep.  No math expected. 
3. **SketchZipper for Arduino?**  Add the Arduino sketchbook and `.ino` files
   to it, so it's one tool all year, or write a second tool?
   > Yes, we should update SketchZipper to be able to select a folder to look in and to be able to search for Arduino files as well.
4. **How do students record the video?**  Photo Booth on the lab Mac, their
   own phones, or something else?  Can Canvas take the file sizes?
   > Photo Booth on their assigned 1:1 laptop
5. **A helper library?**  The Processing quarter had SpriteGame to hide the
   hard parts.  Adafruit's `CircuitPlayground` object already does that job, so
   the draft uses it as is.
   > Yes, no need to reinvent that
6. **A book?**  The same textbook treatment, chapters built from the lessons,
   or Canvas pages and Sparky only this time?
   > Let's keep the book treatment as well.  I found that very helpful.
7. **The lesson list.**  What's missing, what's too much, and what order?
   Lessons you've taught before on this board are worth more than this draft.
   The fourth draft (section 3) makes color sensing Lesson 2's second
   meeting, as Jason taught it last year, and moves the accelerometer to a
   bonus lesson.
8. **The `for` loop.**  Lighting all ten pixels at once takes a `for` loop, or
   ten lines of `setPixelColor()`.  Last year's color deck used `for`, typed
   with care, and in the Processing quarter `for` became a bonus lesson as *"a
   step too far."*  The fourth draft leans to the third of these, because the
   exercise Jason described reproduces the color on **one** pixel:
   - **A pattern to copy.**  `for` comes in at Lesson 2, since the ring is ten
     pixels, as a line to type exactly, not an idea to master.  Bonus A then
     explains it.
   - **Ten lines.**  Lesson 2 sets each pixel by hand.  Long, but nothing new.
   - **No `for` in a core lesson.**  Lesson 2 lights one pixel, and the ring is
     Bonus A.
9. **"Those materials."**  Last year's touch deck offers *"different touch
   things"* to attach to the pads.  What are they:  alligator clips, foil,
   fruit, conductive tape?  Is there enough for everyone, so it can be part of
   Lesson 5, or is it a bonus (Bonus E)?
10. **Last year's 1) and 3).**  The decks are numbered 2) and 4).  Were there a
    1) and a 3) for the Circuit Playground, and what did they cover?
    > Settled 2026-12-11:  they're gone.  Not in Drive, not in last year's
    > Canvas course, and Jason's laptop was wiped over the summer.  The two
    > decks in `lessons/last_year/` are all that's left, and every other lesson
    > starts from scratch.
11. **Copying a color:  by code, or by hand?**  In Lesson 2, Day 2, does the
    code copy the sensed color straight onto another pixel, or do students read
    the numbers and tune a pixel by hand until it matches the real thing?  By
    hand is more of an exploration, and brings the Serial Monitor in at Lesson
    2 instead of Lesson 4.
12. **Twelve meetings into eleven.**  Touch is two meetings now, which makes
    twelve.  The fifth draft merges the buttons and the first sounds into
    Lesson 3, *Press Play*, since a doorbell is the obvious first thing to do
    with both.  That's two new things in one meeting, though the buttons are
    small:  `if` is from Chapter 6.  The other ways:  the project goes from
    three meetings to two, or the flex day goes.
13. **Which octave?**  The usual names, *scientific pitch*, call 440 `A4`, and
    middle C, 262, `C4`:  the five notes in last year's touch deck are C4 to G4.
    Jason's message named 440 `A3`.  Use the usual names, so they match any
    chart or piano app a student looks up, or keep last year's?
    > Settled 2026-12-11:  the standard names.  `A4` is 440 and `C4` is 262.

