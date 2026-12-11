# Notes for Claude

- This is the twin of `../Processing-Sprite`, the same class's first quarter.
  Its `lessons/chapters/BOOK_PLAN.md` and `PROCESS.md` hold the conventions:
  the reader (sixth graders), the register, the meeting length, the Sparky
  rules, and the Canvas pipeline.  Follow them here unless `COURSE_PLAN.md`
  says otherwise, and reuse its tools (`build_canvas_html.ps1`,
  `build_helpers.ps1`, `build_chapter.lua`) rather than writing new ones.
- Every line of code in a lesson is real:  compiled with `tools/verify.sh build`.
  Never say a sketch works on the board unless it was run on a board.
- Point back to Processing instead of re-teaching what students already know
  (`setup`, RGB color, `if`, objects and dot methods).  The table is in
  `COURSE_PLAN.md`, section 2.
- The board is the **Circuit Playground Classic** (`adafruit:avr:circuitplay32u4cat`),
  with nothing wired to it in the core lessons.  Never use Express-only
  features (IR, pads A1 to A7, the double-tap reset).
- `COURSE_PLAN.md` section 1 is a deadline:  the Classic's `avr-gcc` and
  `avrdude` are Intel-only, and the next macOS drops Rosetta.  Check on it
  whenever the toolchain comes up.  Jason's Mac has no Rosetta and now builds
  natively through `tools/native_toolchain.sh` (Homebrew avr-gcc@9 and
  avrdude, Arduino's arm64 ctags, wired in by `platform.local.txt`).  If a
  build fails with `bad CPU type in executable`, a core update has dropped
  the overrides:  re-run the script.
