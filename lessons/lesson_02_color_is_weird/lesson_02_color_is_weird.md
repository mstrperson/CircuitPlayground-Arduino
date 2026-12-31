# Lesson 2 - Color Is Weird

The teacher's part of [Chapter 2](../chapters/chapter_02_color_is_weird.md), for two
55-minute meetings.  The teacher version of the book prints each section below just
before the chapter section with the same number.  What the labels mean, and the
thinking behind them, is in [`teacher_front.md`](../chapters/teacher_front.md).

**The big idea.**  A color is three amounts of light, and what a person sees depends
on the light, the eye, and whatever is next to it.  On the first day students send
colors to the board.  On the second, the board looks at a color and sends back three
numbers.

**By the end, every student can say:**

- Day 1:  a pixel is red, green, and blue light, and brown is dark orange in a
  picture with brighter colors around it.
- Day 2:  the sensor only measures how much light, so the board flashes red, green,
  and blue to work out the color.

---

# Day 1 - Same numbers, different light

**What's new for them.**  Pixels with numbers, and `setBrightness()`.  They've used
three-number color for a whole quarter, so lean on it.  The surprise only works
because they already know what `150, 75, 0` is supposed to look like.

**Have ready.**  Something to put over every ring.  Several layers of tissue work
best, because the lights stay separate even at full brightness.  A sheet of printer
paper works too, though the bright ones run together.  Have Processing open on the
projector with **Tools → Color Selector** showing, and the [*Brown; color is weird*](https://www.youtube.com/watch?v=wh4aWZRtTwU)
video cued up.  You'll show three parts of it, about six minutes in all.  The times are
in 2.4.

| Minutes | Section | What happens |
|---|---|---|
| 0 to 5 | Open | Three numbers they know, and a guess |
| 5 to 15 | 2.1 | Light one pixel, and find the rest |
| 15 to 21 | 2.2 | Processing's colors on the ring |
| 21 to 27 | 2.3 | The board turns itself down |
| 27 to 37 | 2.4 | Brown needs a picture, with the video |
| 37 to 41 | 2.5 | Brightness isn't even |
| 41 to 50 | 2.6 | Students pick a path |
| 50 to 55 | Close | Record the video, and upload to Canvas |

**If time runs short.**  Cut 2.5, and steer students toward the other paths, since
*Even steps* depends on it.  Then spend a minute on it before `gamma8()` on Day 2.
Protect 2.4, the paths, and the last five minutes.

## Open - Three numbers they know

**The idea.**  Put `150, 75, 0` in the Color Selector and have the room name it.
They'll say brown.  Then ask what the board will show if you send it those same three
numbers.

**Ask** for guesses, and write them where everyone can see them until 2.2.  Most of
the room will say *brown*, and that's a sensible thing to say.

**Ask,** while you're at it, which one runs once and which one runs over and over.
They need both today, and it brings back last time in ten seconds.

## Talk 2.1 - A pixel is three lights

**The idea.**  Each light in the ring is a **NeoPixel**, and each NeoPixel is three
tiny lights packed together.  The three color numbers say how bright each one is, and
the eye does the mixing.  Type the first sketch together, and at `setPixelColor()`
name all four numbers:  which pixel, then red, green, and blue.

**Be ready for** *why does it start at zero?*  Computers count how far you are from the
start, and the first one is zero steps away.  That's why the last of ten pixels is
`9`.

**Be ready for** *why is `loop()` empty?*  A pixel keeps its color until it gets a new
one, so telling it once is enough.  That's a good question to hand back to the room:
where would the line go if it only has to run once?

**Reaching everyone.**  Finding pixels `9`, `1`, and `5` has everyone doing the same
small job, and it finishes at different speeds.  Ask the early ones to work out where
pixel `7` is before they light it.  A student who's still typing can find the pixels
on a neighbor's board and be ready for 2.2 with everyone else.

**Before you go on.**  Point to a place on the ring, and have the room call out its
number.

## Talk 2.2 - Processing's colors on the ring

**The idea.**  Four more colors go on:  yellow, brown, grey, and a very dark grey.  Let
the room look before you say anything.  This is one to see first and explain after.

**Ask** which ones look right, which look wrong, and whether one is missing.  Then go
back to the guesses from the start of class.

**Be ready for** disagreement about what color something is.  Two people can look at
the same pixel and name it differently, and the amount of paper over it matters too.
Have them describe what they see before anyone settles on a name.

**Be ready for** a student who can't tell some of these colors apart.  Some people are
colorblind, and a sixth grader may not know it yet.  Working in pairs
helps, and so does reading the three numbers aloud, because the numbers are the same
for everyone.  Don't call on anyone to name a color in front of the class.

**Before you go on.**  Tell them there are two reasons, one in the board and one in
their eyes.  The next two sections take them one at a time.

## Talk 2.3 - The board turns itself down

**The idea.**  `begin()` turns every pixel down to less than a tenth of what the
student wrote.  `255` becomes `20`, and `10` becomes `0`, which is why pixel `4` is
dark.  One line, `setBrightness(255)`, right after `begin()`, sends the numbers
through whole.

**Diffusers go on before anyone uploads.**  At full brightness the bare lights are
uncomfortable to look at, and one student will want to test that.

**Ask** what happened to pixel `4`, and then whether brown is brown yet.  Pixel `4`
comes on with a faint glow, and its color is hard to name because pixel `3` spills
over it.  Brown is still orange, which is where 2.4 starts.

**Be ready for** a pixel `4` that's still dark.  The student has probably put
`setBrightness()` at the bottom of `setup()`.  Each color shrinks as it's set, and by
then pixel `4` is already `0`.  Ask them to read `setup()` to you in order, and stop
them at that line.

**Be ready for** *how do I make it black?*  A pixel can only add light, so black is a
pixel that's off.

## Talk 2.4 - Brown needs a picture

**The idea.**  The numbers get there whole now, and brown still looks orange.  This
part is the eye.  Brown is dark orange with brighter colors around it, and a pixel on
a dark board has no picture around it.  Show the video here, while they're still
looking at the orange.

**Show three parts of the video.**  Each start time is a link that opens the
video at that spot.

| Start | Stop | Chapter |
|---|---|---|
| [0:00](https://www.youtube.com/watch?v=wh4aWZRtTwU) | 0:57 | The introduction of brown |
| [3:27](https://www.youtube.com/watch?v=wh4aWZRtTwU&t=207s) | 5:10 | RGB lighting limitations |
| [7:21](https://www.youtube.com/watch?v=wh4aWZRtTwU&t=441s) | 10:43 | Demonstrating context |

That's six of this section's ten minutes.  Save the other four for the white pixel and
the talk about it.

**Have them test it.**  Pixel `1` becomes full white, right beside the brown one.  Many
students will expect that to fix it, and it doesn't.  A screen's pixels are too small
to see one at a time, so they blend into a picture.  The ring is ten large lights with
dark board between them, and the eye keeps them separate.

**Be ready for** *so brown isn't real?*  Brown is as real as any other color.  It's a
color the eye makes from more than one thing at a time.

**Be ready for** *why is the grey blue?*  That one is the pixel's doing.  Its three
lights aren't balanced the way a screen's are, so equal numbers lean toward blue.

**Reaching everyone.**  Some students need to see this more than hear it, and
*Demonstrating context* is the part for them.  Play a piece of it again if faces look
puzzled.  For a student who's ready to go further:  which other colors need a picture
around them?

**Before you go on.**  Have them explain to a neighbor, in one sentence, why brown
looked orange.  Listen for *brighter things around it*.

## Talk 2.5 - Brightness isn't even

**The idea.**  Four reds, at `255`, `128`, `64`, and `32`.  `128` is half of `255`, and
it looks nearly as bright.  The pixel really is putting out half the light.  Eyes are
good at telling dim lights apart, and bad at telling bright ones apart.

**Ask** for the arithmetic first, and then have them look.  If time is tight, show it
on your own board under a diffuser.

**Before you go on.**  Tell them to remember this one, because Day 2 uses it.

## Work 2.6 - Pick a path

**The idea.**  These nine minutes are for going somewhere with what they've seen.  All
five paths use the ring that's already lit, so nobody has to start over.

**How to offer them.**  One sentence each, the same weight for each, and then let them
choose.  Nine minutes is enough for one path, or for a start on two.

| Path | What it exercises | Who it often suits today |
|---|---|---|
| Match your color | changing one number at a time, and comparing | anyone who loved making a character last quarter |
| Color by number | picturing a color from its numbers, with no typing | students who think best out loud or with a friend;  anyone tired of the keyboard |
| Two numbers, one color | reasoning from a table and from evidence | students who like a puzzle more than a product |
| Even steps | careful looking, and deciding when it's good enough | patient students, and artists |
| Make it move | order and timing, and a function with a box to fill | students who want something to happen, or want more to hold in mind |

**Each star is different.**  A matched color, a page of numbers on paper, and a light
that travels can all be *Made It Mine*.

**Be ready for** a student who changes all three numbers at once and gets lost.  Ask
what's wrong with the color:  too yellow, too pale, too dark?  Then ask which one
number would help.

**What to listen for in *Two numbers, one color*.**  At the default brightness the board
turns `13` and `24` both into `1`, so the two pixels match exactly.  `25` becomes `2`,
and the next change after that is at `37`.  A student with the idea will say that lots
of numbers get squeezed into a few.

**What to listen for in *Even steps*.**  The numbers have to bunch up at the low end.
Something like `255`, `120`, `42`, `10`, `2` is reasonable, and nobody's will match
anyone else's exactly.  A student who gets here has worked out what `gamma8()` is for,
a day early.  Ask them to help explain it next time.

**Be ready for** a light that moves and leaves a trail.  The old pixel is still on
because nothing turned it off.  Ask what pixel `0` was last told to do.  Some students
will like the trail and keep it, and that's a fine choice.

**`hop(int pixel)` may be new.**  They've written functions, and this one has a box in
the parentheses that gets filled each time they use it.  Only students on that path
need it today, so explain it at their table.

**Where Sparky fits.**  Closed through the talks, and open here.  If a student goes to
it first, ask what they've tried on the ring.

**Reaching everyone.**  *Match your color* and *Even steps* both lean on seeing color
well.  A colorblind student can do *Even steps* in whichever color is clearest, and
*Two numbers, one color* only asks whether two lights match.  Offer it quietly, if at
all.  They may already have a way that works.

## Close - Hand it in

**The idea.**  Stop with five minutes left.  Students record ten seconds of the ring
with the diffuser on, and turn in the sketch, the video, and a sentence or two about
what they found out.

**Be ready for** a video that's a white blur.  Photo Booth has trouble with bright
lights.  Another layer of tissue helps, and so does holding the board farther back.

**Be ready for** *I was on Color by number, and I don't have a sketch.*  They turn in
the sketch with the colors they tried on the ring, and a photo of their paper if they'd
like to add it.

**Ask** while the videos upload.  Have students from different paths say what they
found.  Then ask everyone what a pixel does with `0, 0, 0`, and why the brown looked
orange.

**What's next.**  Today they sent colors to the board.  Next time the board looks at a
color and tells them what it sees.  Ask them to bring something small in one strong
color if they'd like to, and have plenty ready for everyone who doesn't.

---

# Day 2 - The board can see

**What's new for them.**  A sensor, and `byte`.  The rest of the sketch is Day 1's
lines with variables in place of numbers.

**Have ready.**  Things to hold up:  sticky notes or construction paper in plain red,
green, and blue, and a few shiny, black, and white things.  Keep a piece of red paper
at the front for 2.7.  Put `examples/Lesson02_ColorSensor` on your own board, and try
it in your own room, because the light in the room changes what the sensor sees.

| Minutes | Section | What happens |
|---|---|---|
| 0 to 4 | Open | Find the eye |
| 4 to 11 | 2.7 | How it finds a color it can't see |
| 11 to 28 | 2.8 | Type the sketch together, and hold something up |
| 28 to 35 | 2.9 | Washed out |
| 35 to 41 | 2.10 | Even out the brightness, with `gamma8()` |
| 41 to 50 | 2.11 | Students pick a path |
| 50 to 55 | Close | Record the video, and upload to Canvas |

**If time runs short.**  Cut 2.10.  The sketch works without it, and every path does
too.  Protect 2.7, the paths, and the last five minutes.

## Open - Find the eye

**The idea.**  Have everyone find the eye printed on their board.  That's a light
**sensor**, and a sensor measures something in the world and turns it into a number.
The light sensor, the thermometer, and the microphone all come back in Lesson 4.

**Ask** which three lights are inside a pixel.  They need red, green, and blue fresh in
their minds for 2.7.

## Talk 2.7 - How it finds a color it can't see

**The idea.**  This sensor measures how much light reaches it, and that's all it
measures.  A bright red and a bright green look the same to it.  The board gets around
that by flashing pixel `1` red, then green, then blue, and measuring what bounces back
each time.

**Ask** how they'd use a sensor like that to find a color, and give them half a minute
with a neighbor before you explain.  Somebody usually gets close.

**Show it with the red paper.**  Red light bounces back off it, and most of the green
and blue doesn't.  A lot of red, a little green, a little blue:  that's what a red
thing looks like in numbers.

**Reaching everyone.**  This is easier to act out than to picture.  Three students are
the flashes, one is the red paper, and one is the sensor who only gets to say *a lot*
or *a little*.  *Be the sensor*, in 2.11, grows out of this.

**Before you go on.**  Ask which flash bounces back the most from something blue, and
then from something white.  White is the harder one.  All three come back.

## Talk 2.8 - Type the sketch, and hold something up

**The idea.**  Type it together.  `setup()` is Day 1's, so go quickly there and slow
down in `loop()`, where five lines each do one job:  turn everything off, make three
empty boxes, look, show what's in the boxes, and wait.

**`byte` is the new word.**  It's a number from `0` to `255`, the size of one color
number, and `senseColor()` only accepts boxes of that size.  A student who types `int`
out of habit gets an error that begins `cannot bind non-const lvalue reference`, and
nobody in the room should be expected to read it.  It means the boxes are the wrong
type.  The `uint8_t` at the end of that message is C++'s own name for a `byte`.

**Be ready for** *why do we turn them all off first?*  A lit pixel shines into the
sensor too, and gets measured along with everything else.

**Diffusers come off the side with the eye.**  Then everyone uploads and looks for three
quick flashes on pixel `1`.

**Be ready for** pixel `6` to light up before anyone has held up anything.  The room's
light is enough to give it a number.  Leave the question open, because 2.9 answers it.

**Have them hold up** something red, almost touching the eye, and then green, and then
blue.  Ask whether the copy is as strong as the real thing.  Red comes out more pink
than red.

**Be ready for** things that aren't quite the color their owner says.  A teal thing is
some green and some blue, and it's harder to copy than a plain red or a pale blue.  Lend
a plain-colored one.

**Reaching everyone.**  This is the longest stretch of typing this week.  The finished
listing is in the chapter for anyone who falls behind, and a pair can share one board
and both hold things up to it.

**Before you go on.**  Every student has seen pixel `6` answer to something they held up.

## Talk 2.9 - Washed out

**The idea.**  The pale look is called **washed out**, and it's the color with white
mixed in.  The white comes from light that never touched the red thing:  the room's
light, and light from pixel `1` that goes sideways into the eye.  It adds to all three
numbers at once, and all three together make white.

**Ask** where the white might be coming from before you say.  Then ask for a guess:  in
a darker spot, will the copy be more washed out, or less?

**Be ready for** almost no change.  When we tried a shiny red thing with a hand cupped
around it, the copy was pink both ways.  Pixel `1`'s own light still gets in, and a
shiny thing bounces back every color.  Most of the room will have guessed *less*, and
it was a good guess.  Ask what light is left once the room's is blocked.

## Talk 2.10 - Even out the brightness

**The idea.**  On Day 1, `128` looked nearly as bright as `255`.  `gamma8()` takes a
color number and hands back one that's turned down to match the eye.  `255` comes back as
`255`, and `128` comes back as `42`.  The pale extra light is in those middle numbers, so
it gets turned down the most.

**Be ready for** `red = gamma8(red)` to look wrong to them.  In math class, a thing can't
equal something else made out of itself.  Here it's an instruction:  take the number out
of the box, turn it down, and put it back in the same box.  They did this last quarter
with `score = score + 1`.

**Ask** whether it's better or worse, holding up the same red thing.  The copy comes out
distinctly redder.  Duller things come out darker, and some students will like the old
way more.  Either one is fine in what they hand in.

**Before you go on.**  If anyone made *Even steps* on Day 1, have them say what they
noticed about their numbers.

## Work 2.11 - Pick a path

**The idea.**  Everyone has a board that looks at a color and copies it.  Five paths
again, and nine minutes.

**How to offer them.**  One sentence each, as before.  Students can go back to the kind
of path they liked on Day 1 or try another kind.

| Path | What it exercises | Who it often suits today |
|---|---|---|
| Color hunt | testing, and keeping track of what happened | students who want to be up and moving;  anyone who'd like a clear first step |
| Be the sensor | what the three numbers mean, with no typing | students who think best out loud;  anyone for whom 2.7 is still fuzzy |
| Fool the sensor | reasoning about where light comes from | students who like a puzzle, and students who like to break things |
| Red alarm | an `if` that compares two measurements | students who want the board to decide something |
| Change the color | what a variable holds, and what happens when you trade them | students who like surprises, and students ready for more math |

**Be ready for** a hunt that turns into wandering.  Ask to see the list.  Five things and
what the board showed for each is plenty to talk about.

**What to listen for in *Fool the sensor*.**  With nothing held up, the board still
measures the room and pixel `1`'s sideways light.  On our board each number
came out between about `70` and `130`, before `gamma8()`, and changed from one second to
the next.  So pixel `6` may change color with nobody touching anything.  The room's
lights are the likely reason, since many of them flicker too fast for us to see.

**The red screen is a surprise.**  Pixel `6` goes dark, and students will think it broke.
Without the `gamma8()` lines it comes up white.  The screen looks bright red to us, and
the sensor hardly notices it.  What the sensor does see is pixel `1`'s own flashes,
bouncing off the glass.  A shiny thing bounces back every color, and all three together
make white.  The numbers are small, around `10` to `15`, so `gamma8()` turns them all into
`0`.  Ask what the screen blocks, and then ask what's shiny.

**What to listen for in *Change the color*.**  Trading red and blue turns a red thing
blue.  `255 - red` gives the opposite:  a red thing comes out blue-green and
bright.

**Be ready for** a red alarm that goes off for orange, for pink, and for a bare hand.  The board is doing
what the `if` says, because red really is the biggest number for all of those.  Ask what
number would have to be different for the things they *do* want.

**Where Sparky fits.**  The same place as Day 1.

**Reaching everyone.**  A student who has trouble telling colors apart can do *Be the
sensor* or *Red alarm* and let the numbers do the work.  *Color hunt* goes well in pairs,
with one holding and one writing.

**As you walk,** ask what the board showed, and which of the three numbers they think was
too big.  *Why do you think so?* is worth asking about a right answer too.

## Close - Hand it in

**The idea.**  Stop with five minutes left.  Students record ten seconds of holding things
up to the eye, saying what each one is, and turn in the sketch, the video, and a sentence
or two.

**Be ready for** a hand in front of the camera.  The thing they're holding covers the board.
Have a neighbor hold the laptop or the board, and film from the side where pixel `6` is.

**Ask** while the videos upload:  what does the light sensor measure?  Then how does it
find a color?  Finish with things the board got wrong, and what students think happened.

**What's next.**  Buttons, and a speaker.  The board gets loud.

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

Every Check in this lesson was tried on a real Classic, on one Mac, by eye.  The moving
light in 2.6 was filmed there, and the numbers in *Two numbers, one color* and *Fool the
sensor* were read back from it.  Colors depend on the room and the diffuser, so look at
your own board in your own room before class.  *Red alarm*, the red
laptop screen, and *Change the color* were tried there too.  Still to try:  a plain green
thing.
