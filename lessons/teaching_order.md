# Teaching Order

What the teacher talks about in each lesson, and in what order.  The
teacher explains one idea, the class does it together, and then students work on
their own.

| Lesson | Meetings | Plan |
|---|---|---|
| 1  Hello, Board | 1 | [written out in full](lesson_01_hello_board/lesson_01_hello_board.md) |
| 2  Color Is Weird | 2 | [written out in full](lesson_02_color_is_weird/lesson_02_color_is_weird.md) |
| 3  Press Play | 1 | order below |
| 4  Read the Room | 1 | order below |
| 5  Touch | 2 | order below |
| 6  Build Your Gadget | 3 | order below |
| Flex day | 1 | Save it for the first lesson that runs over.  Lesson 1 is the likeliest, because every laptop has to find its board. |

## How every meeting runs

1. **Open** (about 5 minutes).  Review out loud, then today's question.
2. **Talks.**  Three to five, each one idea, each ending with something on
   every board.  About two thirds of the period.
3. **Work time** (about 10 minutes).  Several paths, and the student picks
   (`chapters/EDITIONS_PLAN.md`, 8).  The tables below were drafted with less time
   and one task each, so each needs its paths when it's written out in full.
4. **Close** (5 minutes when there's something to turn in, and 3 when there isn't).
   There's no homework, so students record the video and upload everything to Canvas
   before they leave.  Ask the closing questions aloud while the videos upload.

**A talk has its chapter section's number.**  Talk 1.4 teaches section 1.4, so the
teacher's page and the student's page always match.  In the tables below, Talk 1
of Lesson 3 will be 3.1, and a second day carries the count on.

The teacher's part describes what to be prepared for, in full sentences, and leaves
the wording to the teacher.  Its labels, and the thinking behind the course, are in
[`teacher_front.md`](chapters/teacher_front.md).  Lesson 1 is written this way.
Lesson 2 is still in the first, more scripted form, and gets rewritten once Jason
has marked up Chapter 1.

**Predict and explain.**  Sometimes students predict what they'll see.  Sometimes they
see the exciting thing first, and then try to explain it.  Either way, the reason comes
out in the same talk.

**Four levels.**  Every chapter has them:  Getting Started, Got It Working, Made It
Mine, and Went Beyond.  Made It Mine is the goal for everyone, and each path says what
it looks like.

**Type together.**  New code goes up one line at a time, with one sentence about
each line.

---

# Lesson 3 - Press Play

**By the end, every student can say:**  "A button is a yes-or-no question, and
`if` acts on the answer."

| Minutes | Topic, in order | The point to make |
|---|---|---|
| 0 to 5 | **Open.**  Review `if` from last quarter's collisions | "`collidesWith()` answered true or false.  So does a button." |
| 5 to 14 | **Talk 1.**  `leftButton()` | True while it's pressed, false when it isn't.  Type an `if`/`else` that turns the red LED on and off. |
| 14 to 18 | **Talk 2.**  `loop()` is asking all the time | It checks the button thousands of times a second, which is why the light seems to answer instantly. |
| 18 to 28 | **Talk 3.**  `playTone(440, 200)` | Two numbers:  how high, and how long.  The first counts vibrations per second, called **frequency**.  Bigger is higher.  Try `220`, `440`, `880`. |
| 28 to 34 | **Talk 4.**  The doorbell | Two `playTone()` lines inside one `if`.  *Ding, dong.* |
| 34 to 40 | **Talk 5.**  The board does one thing at a time | Put a two-second note on the right button.  While it plays, press the left button.  Nothing happens, because `loop()` is waiting for the note to finish. |
| 40 to 50 | **Work.**  A sound for each button | Finished early:  use the slide switch as a mute. |
| 50 to 55 | **Close, and hand in** | "What does `leftButton()` give you?"  "What are `playTone()`'s two numbers?"  "Why did my second button get ignored?" |

**Running late?**  Cut Talk 2, and say it in one sentence during Talk 5.

**Know before you teach it.**  On the Classic, `playTone()` waits twice:  once
while the note sounds, and once more in silence.  So `playTone(440, 2000)` ties up
the board for about four seconds, and there's a gap after every note.  Students
will hear it and ask.  It's in the library's code, version 1.12.0.

---

# Lesson 4 - Read the Room

**By the end, every student can say:**  "A sensor turns the world into a number,
and I pick the number that matters."

| Minutes | Topic, in order | The point to make |
|---|---|---|
| 0 to 5 | **Open.**  What did the eye measure in Lesson 2? | How much light.  "Today we get to see the number." |
| 5 to 15 | **Talk 1.**  The board can talk back | `Serial.begin(9600)` in `setup()`, `Serial.println()` in `loop()`.  The cable carried the program down, and now it carries numbers up.  Open the Serial Monitor. |
| 15 to 23 | **Talk 2.**  `lightSensor()`, and where the number comes from | From `0` to `1023`.  Cover the eye, then point it at the window.  "Light changes the **voltage**, which is how hard the electricity is pushing.  The board turns that push into a number." |
| 23 to 28 | **Talk 3.**  The Serial Plotter | The same numbers as a picture.  Everyone makes a wave with their hand. |
| 28 to 34 | **Talk 4.**  Two more sensors | `temperatureF()`:  put a finger on the thermometer.  `soundSensor()`:  near `0` when it's quiet, and it swings above *and* below zero when it's loud. |
| 34 to 43 | **Talk 5.**  Pick a number that matters | That number is a **threshold**.  Build a night light together:  `if (light < dark)`, light a pixel.  Everyone reads their own numbers first, then picks `dark`. |
| 43 to 50 | **Work.**  Make the board react to the room | Any sensor, any threshold, a light or a sound. |
| 50 to 55 | **Close, and hand in** | "What does a sensor give you?"  "What's a threshold?"  "Why is yours different from your neighbor's?" |

**Running late?**  Cut Talk 4.  Protect Talk 5, because Lesson 5 starts from it.

---

# Lesson 5 - Touch

## Day 1 - You're part of the circuit

**By the end, every student can say:**  "My finger changes the number, and I
chose the threshold."

| Minutes | Topic, in order | The point to make |
|---|---|---|
| 0 to 5 | **Open.**  Review thresholds | "Last time the room changed the number.  Today you do." |
| 5 to 12 | **Talk 1.**  What touch is | Your body can hold a little electric charge.  Touch a pad, and you become part of the **circuit**.  The board measures the difference.  The word is **capacitive** touch, and a phone screen works the same way. |
| 12 to 20 | **Talk 2.**  `readCap(3)` in the Serial Monitor | The pads that work are `0`, `1`, `2`, `3`, `6`, `9`, `10`, and `12`.  Type it together, and watch the number. |
| 20 to 28 | **Talk 3.**  Four experiments, written down | No touch, light touch, firm touch, two fingers.  Put the class's numbers on the board. |
| 28 to 32 | **Talk 4.**  Why everyone's numbers differ | Damp skin, temperature, humidity, metal nearby.  That's why you can't copy a neighbor's threshold. |
| 32 to 42 | **Talk 5.**  Choose a threshold, and make it beep | Somewhere between *not touching* and *touching*.  The variable goes above `setup()`, like `score` did last quarter.  Then `if`, then `playTone()`. |
| 42 to 52 | **Work.**  A second pad with a second note | Finished early:  a third and a fourth. |
| 52 to 55 | **Close** | "What number did you pick, and how?"  "What does your finger do to the circuit?" |

**Running late?**  Cut Talk 4 to one sentence.

## Day 2 - Notes with names

**By the end, every student can say:**  "`#define` gives a number a name."

| Minutes | Topic, in order | The point to make |
|---|---|---|
| 0 to 5 | **Open.**  Show `playTone(262, 200)` and ask what note it is | Nobody can tell by looking.  That's the problem to solve. |
| 5 to 13 | **Talk 1.**  Notes have names | Play C, D, E, F, G, A.  `C4` is middle C, `262`.  `A4` is `440`.  The `4` says which octave. |
| 13 to 23 | **Talk 2.**  `#define C4 262` | "Before the code is built, every `C4` is swapped for `262`."  Name first, then number.  It goes after the `#include`. |
| 23 to 28 | **Talk 3.**  The two mistakes | An `=` or a `;` on a `#define` line gets swapped in along with the number, and Verify stops.  Show one. |
| 28 to 35 | **Talk 4.**  Pads become an instrument | One `if` per pad, one named note each.  Do two together. |
| 35 to 38 | **Talk 5.**  One note at a time | Touch two pads at once.  The notes take turns, for the reason from Lesson 3. |
| 38 to 50 | **Work.**  Build an instrument and play something on it | *Mary Had a Little Lamb* needs C, D, E, and G.  *Hot Cross Buns* needs C, D, and E. |
| 50 to 55 | **Close, and hand in** | "What does `#define` do?"  "Which is easier to read, `262` or `C4`?  Why?" |

**Running late?**  Cut Talk 5.  They'll run into it during work time.

---

# Lesson 6 - Build Your Gadget

The talks get shorter here, and work time takes over.  Each day still opens with
the whole class and one thing taught directly.

**By the end, every student can say:**  "My gadget reads this, decides this, and
does this."

## Day 1 - Plan it

| Minutes | Topic, in order | The point to make |
|---|---|---|
| 0 to 8 | **Talk 1.**  Every gadget has three parts | **Input, decision, output.**  Take apart the doorbell, the night light, and the touch instrument, and name the three parts of each. |
| 8 to 20 | **Talk 2.**  Watch me build one | Build a small gadget live, thinking out loud:  write the three parts as comments, then get the *input* working before touching the output. |
| 20 to 30 | **Everyone plans.** | One sentence:  "When ____, my board ____."  You approve each one before any code. |
| 30 to 50 | **Work.** | Today's goal is the input, showing up in the Serial Monitor. |
| 50 to 55 | **Close** | Three students read their sentence aloud. |

## Day 2 - Build it

| Minutes | Topic, in order | The point to make |
|---|---|---|
| 0 to 8 | **Talk 1.**  How to find what's broken | Test one part at a time.  Print the number.  Is the input wrong, the threshold, or the output? |
| 8 to 48 | **Work.** | Walk the room and ask, "Which of the three parts are you on?" |
| 48 to 55 | **Close.**  Trade boards | Your neighbor uses the gadget with no help from you.  Write down what confused them. |

## Day 3 - Finish it and film it

| Minutes | Topic, in order | The point to make |
|---|---|---|
| 0 to 6 | **Talk 1.**  What makes a good video | Short.  The board fills the frame.  One action and its result, said aloud.  Show one good take. |
| 6 to 28 | **Work.**  Fix one thing the trade turned up | One fix, then stop. |
| 28 to 40 | **Film and hand in.** | Photo Booth, then the sketch and the video to Canvas. |
| 40 to 55 | **Show.** | Each gadget's input, decision, and output, in the student's own words. |

---

## To check before Lessons 3 to 6 get full plans

The calls in these tables were compiled on 2026-12-30:  the buttons, the tones,
the sensors, the night light, the touch pads, and both `#define` mistakes.  None
of it has been run on a board.  Still to find out from a real one:

- which way the slide switch reads true
- the light, sound, and touch numbers in an ordinary classroom
- how long the silent gap after a note really sounds
- whether a finger moves the thermometer enough to see in six minutes
