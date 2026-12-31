# Two Books - the Student Version and the Teacher Version

Jason, 2026-12-30:  *"For the book we should have a student version and a teacher
version."*  This is the plan.  Chapter 1 is built both ways, 2026-12-31, for Jason
to mark up:  `build/student/Chapter01_Student.pdf` and
`build/teacher/Chapter01_Teacher.pdf`.  Section 7 has his answers.

---

## 1.  The idea

**The teacher version is the whole student version, with the teacher's pages
added.**  The teacher sees exactly what students see, and what to say about it,
in one book.

Both are built from files we already have, so there's no third copy to keep up:

| File | Student version | Teacher version |
|---|---|---|
| `lessons/chapters/chapter_0N_*.md` | yes | yes, word for word |
| `lessons/lesson_0N_*/lesson_0N_*.md` | no | yes |

Fix a chapter once, and both books have the fix.

## 2.  What's in each

| | Student | Teacher |
|---|---|---|
| Cover | *Student Version* | *Teacher Version*, in a different color |
| Preface, *Teaching This Course* | no | once, at the front of the full book, and never attached to a chapter by itself.  `teacher_front.md`:  how and why the course is taught this way, and what the labels mean |
| Lesson at a glance | no | one page for each meeting:  what students can say by the end, what to do before class, the minutes, and what to cut |
| The chapter | yes | yes |
| The talks | no | each one right before the section it teaches |
| The close, and what to look for in the hand-in | no | just before the hand-in section |
| *Check your understanding* | the questions | the questions, then the answers |
| Appendix 1, saving and handing in | yes | yes |
| Appendix 2, the board's methods | no | yes |
| Appendix 3, the Sparky prompts | no | yes |
| Notes to ourselves (*To check on a real board*, `BOARD:` comments) | no | no |

The appendices are divided the way the Processing book labels them:  the first for
students, the other two for teachers.  None of the three is written yet for this
course.

## 3.  How a teacher's page looks

Each section starts with the teacher's talk, in a shaded band.  The student's
section follows in the ordinary type, looking just as it does in the student
version.  The band says what to be prepared for.  It isn't a script.

```
+--------------------------------------------------------------+
| TEACHER      Talk 1.4 - Once, and over and over   36 to 42   |
|                                                              |
|  THE IDEA   setup() runs one time.  loop() runs again and    |
|        again...                                              |
|  ASK   for a prediction before anyone touches the code...    |
|                                                              |
|  BE READY FOR   "it's broken."  One blink and then darkness  |
|        looks like a failure...                               |
|  REACHING EVERYONE   For a student who needs it concrete...  |
|                                                              |
|  BEFORE YOU GO ON   Say a job, and have the room answer...   |
+--------------------------------------------------------------+

1.4  Once, and over and over

What would happen if all four lines ran in setup()?  Make a
guess before you try it.

Build it.  Cut the four lines out of loop() and paste them...
```

- **One color, used only for the teacher:**  slate, with a dark bar across the top.
  The word *Teacher* is printed on it.
- **The labels stand out at arm's length,** in color:  **The idea**, **Ask**, **Be
  ready for**, **Reaching everyone**, **Why this way**, **Before you go on**.
- **The minutes are on the band,** from the lesson's own table.
- **The lesson at a glance is one page,** at the start of each meeting, so it can
  be copied and carried around the room.

**Two layouts considered and set aside.**  Teacher notes in the margin, like a
printed textbook's, would match the student's pages one for one, but the talks are
too long for a margin.  Teacher on the left page and student on the right would
look best open on a desk, but the two sides run to different lengths and would
leave a lot of blank paper.

## 4.  Finding the same place in both

The page numbers won't match, because the teacher version is longer.  The
**section numbers** always will.  "Everybody turn to 1.4" works in both books.

That's why each talk now carries its section's number.  Talk 1.4 teaches section
1.4, and Work 1.6 goes with section 1.6.

The lesson-at-a-glance table can also print the **student's page number** beside
each section, read from the finished student PDF.  That's an extra, for after
both books build.

## 5.  Where each one goes

| Output | Student | Teacher |
|---|---|---|
| Printed book, PDF | yes | yes |
| A PDF for each meeting | the handout | the plan to carry that day |
| Canvas pages | yes | **no** |
| Word files for the student Sparkys | yes | **no** |

Teacher files get `Teacher` in their names and a folder of their own,
`build/teacher/`.  The Canvas and Sparky outputs read only the chapters.

This keeps the teacher version off Canvas and out of Sparky.  It isn't secret:  the
lesson plans are in this repository, and anybody who can open the repository can
read them.

## 6.  Building it

The Processing book's builder, `build_chapter.lua`, already makes the boxes, the
Word files, the Canvas pages, and the book.  This course needs its own copy
anyway, with its own chapter list.  The changes on top of that:

1. **One command each:**  `build_chapter.lua student 01` and `build_chapter.lua
   teacher 01`, then `export_pdf.applescript` for the PDFs.  **Done.**
2. **The weave.**  For the teacher version, take each `## Talk N.M` and
   `## Work N.M` from the lesson plan, and put it in front of `## N.M` in the
   chapter.  The opening goes before the meeting's first section, and the close is
   the hand-in section's own band.  **Done**, for one meeting
   or two.  Each day gets its own glance, Open, and Close, and starts on a new page.
3. **The teacher band,** and the **Path** box.  **Done.**
4. **A check that stops the build** when a talk has no section, when a section has no
   talk, or when the number of answers doesn't match the number of questions.
   **Done.**
5. **The whole book:**  covers, contents, and page layout, with the Processing
   book's `finish_book.applescript`, once for each version.

The order to do it in:

| Step | What you'd have |
|---|---|
| 1 | Chapter 1 in both versions, as PDFs, to mark up |
| 2 | Chapter 2 in both, which tests a chapter with two meetings |
| 3 | The rest, lesson by lesson, as each plan and chapter is written |
| 4 | The front matter, covers, appendices, and student page numbers |

Step 1 is the place to argue about the look, while there's only one chapter to
change.

## 7.  Jason's answers, 2026-12-31

1. **Band before the section, or after?**  *"Yes the teacher's part should come
   before the sections."*
2. **How much script?**  *"Full sentences are helpful, but not like... a script.  It
   should describe what the teacher should be prepared for."*
3. **Who else will teach from it?**  *"Potentially yes, that's why I want the teacher
   portion to carry some teaching-the-teacher my pedagogy vibes.  We don't need to
   include classroom infrastructure tech debugging here."*
4. **Printed, or on a screen?**  *"Both, but we should assume we'll print in color if
   needed."*

## 8.  Several paths in every lesson

Jason, the same day:  *"I also want to have several tangent paths so that we can
support a diverse range of student ability and cognitive maturity.  The 6th graders
are a very wide group in this regard."*

- **Each lesson's work time is a set of paths,** and the student picks.  Chapter 1
  has five.
- **They differ in kind.**  Across a lesson, look for one that makes something, one
  away from the keyboard with a partner, one that breaks or repairs, one puzzle to
  reason out, and one that builds toward a bigger program.
- **Each has a Start here and a Keep going.**  Anyone can start any of them, and
  each one goes deep.
- **In the student version nothing ranks them:**  one color, no order, no word about
  difficulty.  The teacher version says what each exercises and who it often suits.
- **Sparky comes in here,** and not before.  The **Ask Sparky** box goes after the last
  path (`COURSE_PLAN.md`, 7).  A two-day chapter has one for each day.
- **One standard for all of them:**  can the student explain their program?
- **They need time.**  Chapter 1's work time went from seven minutes to thirteen (eleven, once
  the hand-in moved into class), by
  moving the deliberate error out of the talks and into a path.
