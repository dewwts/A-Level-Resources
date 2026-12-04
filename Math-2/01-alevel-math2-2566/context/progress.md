# Progress

Last updated: 2026-10-17
Template version: v1.0.0
Edition: question-only (no solution edition; see Math-2/CLAUDE.md)

## Goal
ข้อสอบ A-Level คณิตศาสตร์ 2 ปี 2566, question-only, at most 3 questions per page.

## Done
- All 30 questions transcribed: `content/2566/q001-015.tex`, `content/2566/q016-030.tex`,
  input from `content/01-exam-2566.tex`. ตอนที่ 1 = ข้อ 1 ถึง 25 (5 choices each),
  ตอนที่ 2 = ข้อ 26 ถึง 30 (mcq without choices). Each part is a `\section*` with the source wording.
- Cover instructions: the two parts as the source states them (25 ข้อ ข้อละ 3 คะแนน รวม 75;
  5 ข้อ ข้อละ 5 คะแนน รวม 25), then "ใช้พื้นที่ว่างในแต่ละหน้าเป็นที่ทดได้".
- Layout: `\vfill` after every `\end{mcq}`, `\clearpage` after every 3rd question. Pages
  (excluding cover): 1-3, 4-6, 7-9, 10-12, 13-15, 16-18, 19-21, 22-24, 25, 26-28 (ตอนที่ 2 starts
  here), 29-30. 12 PDF pages in total. Build: zero `!` errors; checked with pdftotext.
- Figures. TikZ: Q12 garden and path (footprint icon left out, it is decoration), Q13 five
  hexagons, Q18 two histograms, Q20 stacked bar chart (hatching drawn with clipped lines),
  Q23 five box plots (`\mtwoboxplot` macro in q016-030.tex), Q24 dot plot. Tables: Q19
  (booktabs + multirow), Q25 stem-and-leaf (tabular). Cropped at 300 dpi:
  `images/2566/q012-1.png` to `q012-5.png` (the five sketch graphs in Q12, not exact),
  `images/2566/q014.png` (layered pancake picture).

## In progress
- (none)

## Reference coverage
- `references/alevel-math2-2566.pdf`: all 20 pages. Page 1 is the Pixelmath cover (not copied),
  pages 2 to 19 hold ข้อ 1 to 30, page 20 is blank apart from the footer.

## Open questions for the user
- Q3 ค): the source says "โดยที่ $a$ และ $b$ เป็นจำนวนจริงลบ และ $b$ เป็นจำนวนจริงบวก"
  (contradiction). Transcribed as "$a$ เป็นจำนวนจริงลบ และ $b$ เป็นจำนวนจริงบวก" (treated as
  an obvious typo). Please confirm.
- Q15: "ออกจากลิฟต์เดียวกัน" is kept as in the source (probably means ออกจากลิฟต์ชั้นเดียวกัน).
- Q13: "โดยเฉพาะหกเหลี่ยมแต่ละรูป" kept as in the source (wording reads oddly).
- Q21: "ค่าเฉลี่ยของพนักงานแผนกบัญชี" kept as in the source (no "เงินเดือน").
- Q25: the source prints the question without its number (". น้ำหนัก ..."); numbered 25 by position.
- Q23: box-plot values read off the drawing (min, Q1, median, Q3, max):
  1) 20, 25, 30, 50, 65; 2) 20, 30, 40, 50, 70; 3) 25, 30, 45, 60, 65; 4) 30, 35, 55, 60, 70;
  5) 30, 40, 50, 65, 75. The median of plot 4 is drawn slightly left of 55 in the source.
  The source axes also miss a few tick marks; the redraw uses uniform ticks every 5.
- Q18, Q20, Q24, Q25: values taken from the printed labels/dots (Q18 girls 10, 35, 30, 10, 15 and
  boys 20, 25, 40, 10, 5 percent; Q24 counts 1:1, 3:2, 4:2, 6:4, 7:6, 8:2, 9:3, 10:4 = 24).
