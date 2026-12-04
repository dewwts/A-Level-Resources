# Progress

Last updated: 2026-10-17
Template version: v1.0.0
Edition: question-only (no solution edition; see Math-1/CLAUDE.md)

## Goal
ข้อสอบ A-Level คณิตศาสตร์ 1 ปี 2566, question-only, at most 3 questions per page.

## Done
- All 30 questions transcribed: `content/2566/q001-015.tex`, `content/2566/q016-030.tex`,
  input from `content/01-exam-2566.tex`. ตอนที่ 1 (ข้อ 1 ถึง 25) MCQ with 5 choices,
  ตอนที่ 2 (ข้อ 26 ถึง 30) `mcq` without choices. No answers, no solutions.
- Cover: part breakdown from the source (ตอนที่ 1 25 ข้อ ข้อละ 3 คะแนน รวม 75,
  ตอนที่ 2 5 ข้อ ข้อละ 5 คะแนน รวม 25). The source states no exam time, so none is printed.
- Layout: 12 content pages + cover (13 pages). Pages: 1-3, 4-6, 7-9, 10-12, 13-15, 16-18,
  19-20, 21-22, 23, 24-25, (ตอนที่ 2) 26-28, 29-30. Breaks moved where questions are long:
  19-21 do not fit on one page (20 and 21 are long), and 23 + 24 together do not fit, so 23
  is alone and 24 shares a page with 25.
- Figures: TikZ for ข้อ 11 (matchstick staircase), 16 (rectangular box in 3D), 23 (parabola
  and two lines, drawn from f(x) = 4x - x^2, h through (0,4) and (2,0), g through (0,1) and
  (2,0), all read off the source grid), 24 (graphs of f and g on grids), 27 (rectangle split
  into 4 parts), 28 (two standard normal curves). Cropped at 300 dpi: ข้อ 21 boxplot
  (`images/2566/q021.png`), because its whisker and quartile values are not on round grid values.
- Tables with booktabs: ข้อ 4 (truth table), 20 (frequency table, laid out horizontally),
  28 (standard normal table).
- Build: zero `!` errors; per-page question counts checked with pdftotext; pages compared
  against the source.

## Reference coverage
- `references/alevel-math1-2566.pdf`: page 1 is the Pixelmath title page (skipped),
  pages 2 to 18 are ข้อ 1 to 30, fully covered.

## Source typos and ambiguous items
- ข้อ 1: the polynomial is defined as $P(x)$ but the rest of the question uses $p(x)$.
  Kept as in the source.
- ข้อ 12 choice 5: source prints `(1.03)^2` as plain text; typeset as $(1.03)^2$.
- ข้อ 17: source reads "วงรี $\frac{x^2}{2} + \frac{y^3}{3} = 1$" (exponent 3 on $y$,
  which is not an ellipse; likely $y^2$). Kept as in the source; please confirm.
- ข้อ 18: source says "ห้องขนาดเล็ก เข้าพักได้เกิน 2 คน"; changed to "ได้ไม่เกิน 2 คน"
  to match the other two rooms. Source also spells the homestay "โฮล์มสเตย์" once;
  normalised to "โฮมสเตย์". Please confirm.
- ข้อ 20, 21, 24: choice 3 in these questions is "ข้อความ ก) และ ค)" (not ก) และ ข) as in
  ข้อ 2, 4, 8, 14) and choice 5 ends with "เท่านั้น"; kept exactly as the source.
- ข้อ 21: boxplot values are read from the picture only (no numbers printed besides the
  axis); kept as a cropped image so nothing is guessed.

## In progress
- (none)

## Open questions for the user
- Confirm ข้อ 17 ($y^3$) and the ข้อ 18 wording fix above.
