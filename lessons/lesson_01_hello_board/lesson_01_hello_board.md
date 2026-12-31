# Lesson 1 - Hello, Board!

The teacher's part of [Chapter 1](../chapters/chapter_01_hello_board.md).  The
teacher version of the book prints each section below just before the chapter
section with the same number.  What the labels mean, and the thinking behind them,
is in [`teacher_front.md`](../chapters/teacher_front.md).

---

**The big idea.**  `setup()` runs once, `loop()` runs over and over, and the
program lives on the board.  Every student leaves with those three facts and a
light they made blink.  How far past that each one goes will vary a great deal, and
the lesson is built for it.

**What's new for them.**  Uploading, and `delay()`.  Nearly everything else has a
twin in Processing.  Point at the twin every time, because students who think
they're starting over will act like beginners, and they aren't.

**Have ready.**  Your own board, already blinking, and something besides the laptop
to power it from.  Paper for anyone who wants to plan a pattern before typing it.

**Every laptop needs Rosetta.**  It's the piece of macOS that lets a newer Mac run
software built for older ones, and the tools that build and upload a sketch for
this board still need it.  Without it, Verify stops with `bad CPU type in
executable`, and nothing a student changes in their code will help.  The school
installs it on student laptops.  Before the first class, press Verify on one student
laptop, and on your own.  A sketch that builds means Rosetta is there.  If one
doesn't, installing it takes an administrator's password, so ask ahead of time.

| Minutes | Section | What happens |
|---|---|---|
| 0 to 4 | Open | A program you can hold |
| 4 to 9 | 1.1 | Meet the board |
| 9 to 21 | 1.2 | Type the sketch together, line by line |
| 21 to 31 | 1.3 | Send it to the board |
| 31 to 36 | 1.4 | Once, and over and over |
| 36 to 39 | 1.5 | Waiting, and unplugging |
| 39 to 50 | 1.6 | Students pick a path |
| 50 to 55 | 1.7 | Record the video, and upload to Canvas |

**If time runs short.**  Shorten 1.5, and let students find the fast blink on their
own.  Protect 1.4, the paths, and the last five minutes.  Section 1.4 is the idea the whole quarter leans
on, and the paths are where a wide room gets what it needs.

---

## Open - A program you can hold

**The idea.**  Last quarter's programs lived in a window.  This one runs on an
object in your hand, and it keeps running after the laptop is out of the picture.
Show that before you explain it:  hold up your blinking board, unplug it, and power
it from something else.

**Ask** where the program is right now.  Expect *in the laptop*, *in the cable*,
and *in the light*.  Take the answers seriously and leave the question open.
Section 1.5 lets them settle it themselves.

**Why start here.**  Students need something worth explaining before an explanation
is any use to them.  A minute of wondering buys you their attention for the next
ten.

## Talk 1.1 - Meet the board

**The idea.**  The board is a very small computer with lights, buttons, and sensors
already wired to it.  Give them the word *microcontroller*, name the parts, and move
along.  They'll use every part before the quarter is over, so nobody has to
remember the list today.

**Be ready for** a room full of new objects.  Hands will be on the boards the moment
they're handed out, so build that in:  have students hunt for each part as you name
it.  Somebody will ask what the pads around the edge do.  Touch is Lesson 5, and
it's fine to say so and let them look forward to it.

**Be ready for** *which port?*  The two USB-C ports on a MacBook Neo look alike.  Both
charge the laptop and both carry data, so the board works in either one.  The back
one, by the hinge, is faster and is the only one that runs a display.  Apple suggests
charging from the front.  Teach *board in the back, charger in the front*, and if a
student has it the other way around and it's working, let it be.

**Reaching everyone.**  Some students take in a list best by hearing it, some by
finding each part with a finger, and some by reading the table.  Do all three at
once.  A student who already knows boards like this one can tell a neighbor what a
part does, which is harder than it sounds.

## Talk 1.2 - Type the sketch

**The idea.**  Type it together, one line at a time, and say what each line does as
it goes up.  Then connect it to last quarter:  `#include` is `import`, `loop()` is
`draw()`, and `CircuitPlayground` is an object they ask to do things with a dot.

**Be ready for** a very wide spread in typing speed.  This is where the range in the
room shows first, and it says a good deal about keyboards and very little about
thinking.  Wait at the end of each line, and give the fast typists something real
to do with the wait:  predict what the next line will be.

**Be ready for** *why is it called loop?* and *what's a millisecond?*  Both deserve a
real answer.  Have a student work out how long `delay(500)` is instead of telling
them.

**Teach *circuit* lightly.**  Electricity needs a path out and back, and
`redLED(true)` lets it flow through the light.  That's enough for today.  If a
student wants more, ask what they think happens when the path is broken.

**Reaching everyone.**  A student who loses their place needs the finished code in
front of them, and the chapter has it.  Point them there without comment, the way
you'd hand somebody a pencil.  Copying carefully is honest work, and explaining the
copied line to you afterward is where the learning is.

**Before you go on.**  Ask three students to pick any line and say what it does in
their own words.  If they read you the code back, go through it once more.

## Talk 1.3 - Send it to the board

**The idea.**  Processing had one button.  Here there are two jobs:  Verify checks
the code on the laptop, and Upload sends it to the board.  Students who hold those
apart will know where to look when something stops.

**Be ready for** the board to show up as *Unconfirmed board*.  The laptop has found
it and is asking which kind it is.  The board list in the next window also starts out
empty, and says so, until someone types in the search box.  Do this step together,
on the projector, before anyone works ahead.

**Be ready for** the first blinks to go up around the room at very different times.
Let the early ones celebrate.  Then ask them to change one number and guess what
will happen, which keeps them thinking while everyone else gets there.

**Be ready for** error messages, and for students who read one as *I'm bad at this*.
Treat it as mail from the compiler.  Read the message aloud with them and ask what
it's telling them.  Hold off on pointing at the missing semicolon, even though you'll
see it first.  The student who finds it will know how to find the next one.

**Why this way.**  A student who fixes the error with your finger on the line has
learned to wait for your finger.  The goal is a student who doesn't need you.

**Before you go on.**  Every student has made a light blink, on their own board or
sharing with a partner.  Nobody should walk into 1.4 without having seen it work.

## Talk 1.4 - Once, and over and over

**The idea.**  `setup()` runs one time.  `loop()` runs again and again, as fast as
the board can go.  Moving the four blinking lines from one to the other makes the
difference something they can see.

**Ask** for a prediction before anyone touches the code, and get everyone to commit
to one:  it keeps blinking, it blinks once, or it does nothing.  A show of hands is
enough.  Being wrong in good company is easy, and a student who has made a guess
wants to know how it comes out.

**Be ready for** *it's broken.*  One blink and then darkness looks like a failure.
Ask what the board was told to do, and let them discover that it did exactly that.

**Be ready for** nobody to see the one blink.  The board pulses the same red light
while a program arrives, and the blink comes right behind it with no dark gap.  What
the room will see is a glow, and then nothing.  Unplugging the board and plugging it
back in shows the one blink by itself.  Ask why it blinked again when nobody pressed
Upload, and you've started 1.5.

**Reaching everyone.**  For a student who needs it concrete:  `setup()` is putting on
your shoes, and `loop()` is taking steps.  For a student who's ready to go further:
if `loop()` runs thousands of times a second, what is it doing while it's empty?

**Before you go on.**  Say a job, and have the room answer *once* or *over and over*:
waking up the board, checking whether a button is pressed, blinking.

## Talk 1.5 - Wait, and unplug

**The idea.**  `delay()` slows the board to a speed people can see, and the program
stays on the board when the cable comes out.  This is short.  Its job is to answer
the question from the opening.

**Be ready for** a disagreement at `delay(5)`.  Some students will say the light is
simply on, and some will say it's blinking too fast to see.  Ask how they could
find out who's right.  One way is a sketch that leaves the light fully on for two
seconds and then blinks it at `5` for two seconds.  Side by side like that, the
blinking light is plainly dimmer.

**Ask** the opening question again:  where is the program?  Let a student who
answered it differently the first time take it now.

## Work 1.6 - Pick a path

**The idea.**  Everyone has the big idea now.  These eleven minutes are for going
somewhere with it, and the five paths let students of very different readiness do
real work at the same time, on the same four lines of code.

**How to offer them.**  Describe all five in a sentence each, then let students
choose.  Give the paths equal weight, and leave out the words *easy*, *hard*, and
*extra*.  Eleven-year-olds can smell a ranking, and once they do they'll choose by
rank and stop choosing by interest.

| Path | What it exercises | Who it often suits today |
|---|---|---|
| Make a pattern | order, and timing | anyone who wants to make something that's theirs |
| Be the board | what "runs in order" means, with no typing | students who think best out loud, by moving, or with a friend;  anyone for whom `loop()` is still fuzzy |
| Break it on purpose | reading an error message calmly | students who are afraid of breaking things, and students who love to |
| The light that won't turn off | reasoning from evidence | students who like a puzzle more than a product |
| Send a message | noticing repetition, and naming it with a function | students who are already comfortable and want something with more to hold in mind |

**Every path has a star.**  It says what *Made It Mine* looks like on that path, and
the five are different on purpose.  A pattern, an explanation, and a page of code on
paper can all meet the same goal.

**Every path has a second half.**  *Keep going* is where each one gets harder, so a
student can go deep on any of them.  *Be the board* ends in writing code on paper
for another person to run, and that's as demanding as anything on the page.

**Be ready for** a student who picks something far too big or far too comfortable.
Let it ride for a few minutes.  They learn something about choosing, and that's
worth more than the pattern.  Then offer a nudge that leaves the choice to them:
*what would make this more interesting?* or *which part could you get working
first?*

**Be ready for** *I don't know what I'm supposed to do.*  Sit down with them, have them
read you the first sentence, and do just that part together.  Stay for the second one
if they need it.  Check on the quiet students too, especially anyone whose light is
blinking the same way it was ten minutes ago.

**Where Sparky fits.**  Keep Sparky closed through the talks, and let it come out here.
It's set up to kick ideas around, suggest an experiment, and explain an error message.
It will always give out the starter code, and it won't invent the rest.  If a student goes to it before they've tried anything, ask
what they want to make first.

**Be ready for** *can I do something different?*  They're asking permission for
something that doesn't need any.

**As you walk,** ask about the thinking before the product.  *What did you expect it
to do?*  *What did you try?*  *Which line makes that pause?*  Say plainly what's
working and what isn't.  A sixth grader can tell when praise is filler.

**Reaching everyone.**  Watch what a student does today, and let go of what they did
last quarter.  Readiness moves around at this age.  The student who couldn't sit
still for the typing may be the one who sees why the light won't turn off.

**What to listen for in *The light that won't turn off*.**  The light does turn off.
`loop()` starts over and turns it back on a tiny fraction of a second later, too fast
to see.  A good test is putting back a very small `delay()` and making it bigger.

## Close 1.7 - Hand it in

**The idea.**  Stop the paths with five minutes left, wherever students are.  They
record ten seconds of their board in Photo Booth, and turn in the sketch, the video,
and a sentence or two on Canvas before they leave.  There's no homework, so this is
the only time they have to do it.

**Be ready for** groans from students in the middle of something.  Unfinished work is
fine to turn in.  They keep the sketch, and they can go on with it whenever they like.

**Be ready for** uploads that take a while when the whole room sends a video at once.
Keep the videos to ten seconds.  Students who finish first can help a neighbor hold
the board steady.

**Ask** while the videos upload.  Find two or three students from *different* paths,
and have them say what they found out.  Then ask everyone:  what runs once, what runs
over and over, and what will your board do when you plug it in somewhere else?

**What you're looking for.**  *Made It Mine* on the path the student picked.  A short
heartbeat that a student understands completely gets there.  A long program they can't
explain is the start of a conversation.

## Answers to Check your understanding

1. Verify checks and builds the code on the laptop.  Upload does that, and then
   sends it to the board.
2. `setup()`.
3. A quarter of a second.
4. The `#include` line.
5. It runs the last sketch you uploaded, because the program lives on the board.

---

## To check on a real board

Every sketch printed in the chapter was run on a real Classic, on one Mac.  Nobody has
tried the phone charger in 1.5.  Before class, try that, and try the board and port
steps on a student laptop.
