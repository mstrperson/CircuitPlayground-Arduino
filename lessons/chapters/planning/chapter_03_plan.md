# Chapter 3 plan - Press Play

For Jason to mark up before the chapter is written.  Drafted 2026-12-31.  Section 6
has the questions, and that's where feedback is most useful.

**The big idea.**  A button is a yes-or-no question, and `if` acts on the answer.

**New:**  `leftButton()`, `rightButton()`, `playTone()`, and, on one path,
`slideSwitch()`.  **Already theirs from Processing:**  `if`, `else`, `else if`, `&&`,
`int count = 0;` above `setup()`, and `count = count + 1`.

---

## 1.  The meeting

One meeting, following [`teaching_order.md`](../../teaching_order.md).

| Minutes | Section | What happens |
|---|---|---|
| 0 to 5 | Open | `collidesWith()` answered true or false last quarter.  What on this board could answer a question? |
| 5 to 14 | 3.1  Ask the button | `if`/`else`:  the red light is on while the left button is down |
| 14 to 18 | 3.2  Asking all the time | `loop()` asks thousands of times a second |
| 18 to 28 | 3.3  Make a sound | `playTone(440, 200)`:  how high, and how long |
| 28 to 34 | 3.4  The doorbell | two notes in one `if`.  *Ding, dong.* |
| 34 to 40 | 3.5  One thing at a time | a two-second note on the right button, and a left button that gets ignored |
| 40 to 50 | 3.6  Pick a path | five paths |
| 50 to 55 | Close | hand it in |

**See it first, explain it after:**  3.1, 3.3, and 3.5.  **Guess first:**  3.2 (how many
times a second does it ask?) and 3.4 (what happens if you hold the button down?).

**If time runs short:**  fold 3.2 into a sentence in 3.5.

## 2.  The starter code

[`examples/Lesson03_PressPlay`](../../../examples/Lesson03_PressPlay/Lesson03_PressPlay.ino)
is where the class ends up at 3.5.  It grows in this order:  the light (3.1), the ding
and the dong (3.4), and the long note (3.5).

```cpp
void loop() {
  if (CircuitPlayground.leftButton()) {      // is the left button down?
    CircuitPlayground.redLED(true);
    CircuitPlayground.playTone(659, 300);    // ding
    CircuitPlayground.playTone(523, 500);    // dong
  } else {
    CircuitPlayground.redLED(false);
  }

  if (CircuitPlayground.rightButton()) {     // is the right button down?
    CircuitPlayground.playTone(440, 2000);   // one long note
  }
}
```

The light earns its place in 3.5.  When a student presses the left button during the long
note, there's no light and no sound, so it's clear that the board never noticed.

**The mistake to teach:**  leaving off the `()`.  `if (CircuitPlayground.leftButton)` stops
with `cannot convert 'Adafruit_CircuitPlayground::leftButton' from type...`

## 3.  The five paths

| Path | Kind | Start here | Keep going | ⭐ Made It Mine |
|---|---|---|---|---|
| **Two sounds** | makes something | a different sound for each button:  a siren, a robot, a laugh | add pixels to match.  Then try `false` as a third number in `playTone()`, and listen for what changes | each button makes a sound I designed, and I can say which numbers make it sound that way |
| **Be the loop** | a partner, no keyboard | one is `loop()`, asking *left? right?* over and over, out loud.  The other is the buttons, with two hands | add the long note:  `loop()` hums and can't ask until it's done.  When do presses get missed? | I acted out a missed press, and I can explain why the board missed it |
| **One press too many** | a puzzle | count presses, and light one more pixel each time.  One tap lights the whole ring.  Why? | fix it so one tap lights one pixel.  Then hold the button down.  Is it still right? | one tap lights one pixel, and I can explain what went wrong before |
| **Secret switch** | breaks something | the doorbell only rings when the switch is on:  `&&` and `slideSwitch()` | hand it to somebody and have them work out why it's broken | my board has a secret, and I can explain the `if` that keeps it |
| **Buzz in** | builds toward a bigger program | two players, one button each.  The first one lights their side, and the other is locked out | keep score with the ring.  Is it fair if both press at once? | two people played my game, and I can explain how the board picks a winner |

Code each path starts from, kept in
[`verify_ch03.sh`](verify_ch03.sh):

```cpp
  // One press too many, before it's fixed.  int count = 0; goes above setup().
  if (CircuitPlayground.leftButton()) {
    CircuitPlayground.setPixelColor(count, 0, 0, 255);
    count = count + 1;
  }
```

`delay(300);` after the count is the fix most students will find.  It isn't perfect, and
that's the *Keep going*.

## 4.  What the board did

Run on a real Classic on 2026-12-31.  The buttons were "pressed" by a test program, at
exact times, and the class sketch inside it was the one above.

| What we asked | What it did |
|---|---|
| a left press, with the light | on when pressed, and off when let go |
| how often `loop()` asks | about 15,000 times in one second, with the test program counting too |
| `playTone(440, 500)` | takes 1,002 thousandths of a second:  half sound, half silence |
| `playTone(440, 500, false)` | takes 502, with no silence |
| the doorbell | takes 1.6 seconds, with about 0.3 of silence between *ding* and *dong* |
| the right button's two-second note | ties up the board for 4 seconds |
| a left press during that note | ignored:  no light, no sound |
| a left press held until after the note | heard, half a second late |
| *One press too many*, one press of a tenth of a second | counted 157 |
| the same, with `delay(300)` | 1 for a short press, and 2 for a press of half a second |
| *Buzz in*, right pressed 0.03 seconds after left | left wins, and right is locked out |
| the slide switch | `true` at the end marked `+` |

**The speaker,** through the camera's microphone:  `110`, `220`, `440`, `880`, `1760`,
`3520`, and `7040` all played at the right pitch.  `3520` was much the loudest, and `110`
the weakest.  The library's notes say the speaker is loudest around `4000`.

## 5.  For the teacher's part

- **The gap.**  Students will hear it between *ding* and *dong*, and ask.  The board waits
  in silence for as long as the note lasted.  The `false` that turns it off is on the
  *Two sounds* path.
- **Twenty boards at once.**  Sound is the hard part of this lesson for the room, and
  for a student who's sensitive to noise.  Agree on a signal for quiet before 3.3.
  Suggest numbers between `200` and `1000`, and keep the notes short.  Very high notes
  near `4000` are the loudest ones.
- **Holding the button** makes the doorbell ring again and again, because `loop()` keeps
  asking and the answer is still yes.
- **Which one is left?**  Left, with the USB plug at the top.  The board also has `#4`
  printed by the left button and `#19` by the right.
- **Reaching everyone.**  A student who can't hear the difference between two notes can
  still use the light, the pixels, and the numbers.

## 6.  Questions for Jason

1. **The gap.**  Leave it in the class doorbell, the way it's planned, or type `false` from
   the start?  I'd leave it.  It's one less thing to explain, and it gives a path something
   to discover.
2. **3.5's long note is really four seconds,** two of them silent.  Is that a good surprise,
   or a confusing one?  A shorter note, `1000`, would tie up the board for two.
3. **`delay(300)`** as the fix in *One press too many*:  is "good enough, and here's where it
   fails" the right place to leave sixth graders?  The complete fix remembers whether the
   button was already down.
4. **Noise.**  Do you have a way you like to run a loud lesson?

**Still to check on a board:**  that the switch reads `false` at the `-` end;  a real
finger on each button;  and how loud a room of these is.
