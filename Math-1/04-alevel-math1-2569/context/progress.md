# Progress

Last updated: 2026-10-17
Template version: v1.0.0
Edition: question-only (no solution edition; see Math-1/CLAUDE.md)

## Goal
ข้อสอบ A-Level คณิตศาสตร์ 1 ปี 2569, question-only, at most 3 questions per page.

## Done
- All 30 questions transcribed: `content/2569/q001-015.tex`, `content/2569/q016-030.tex`,
  input from `content/01-exam-2569.tex`. ตอนที่ 1 = ข้อ 1 ถึง 25 (MCQ, 5 choices),
  ตอนที่ 2 = ข้อ 26 ถึง 30 (`mcq` without choices), each part a `\section*` with the source wording.
- Cover instructions: both parts with count and points as the source states them
  (25 ข้อ ข้อละ 3 คะแนน รวม 75; 5 ข้อ ข้อละ 5 คะแนน รวม 25), then the scratch-space line.
- Layout: `\vfill` after every `\end{mcq}`, `\clearpage` after every 3rd question (counted across
  the document) and before ตอนที่ 2. Pages: 1 to 3 | 4 to 6 | ... | 22 to 24 | 25 | 26 to 27 | 28 to 30.
  Build: 12 pages (cover + 11), zero `!` errors.
- Figures: ข้อ 12 choices redrawn in TikZ (macro `\pmqtwelve` in q001-015.tex; circle radius 4,
  dashed, cut by x = 2 or y = 2, shading as in the source). Cropped at 300 dpi (curves not exact):
  `images/2569/q005.png`, `q024.png`, `q030.png`. ข้อ 22 table retyped with booktabs.

## Reference coverage
- `references/alevel-math1-2569.pdf`: all 18 pages (p.1 cover, pp.2 to 18 = ข้อ 1 to 30). Complete.

## Source typos fixed (obvious)
- ข้อ 1: "ลูเน้" to "ลูเน่".
- ข้อ 21: "การแจกแจงความน่าจะเป็นจองตัวแปรสุ่ม" to "ของ"; "จำนวนตั้งของการทดลองสุ่ม" to "จำนวนครั้ง".
- ข้อ 28: "เลขารุการ" to "เลขานุการ".
- ข้อ 16: inconsistent "แกน X" / "แกน $X$" made all math `$X$`, `$Y$`.

## Open questions for the user
- ข้อ 3: stem says "ข้อใดเป็นเหตุที่ทำให้การอ้างเหตุผลดังกล่าวไม่สมเหตุสมผล" while the choices are
  all "ผล ...". Kept as in the source; maybe "ข้อใดเป็นผล" was meant.
- ข้อ 5: "สำหรับทุก $x \in D$": $D$ is not defined in the source. Kept as is. The graph is a
  low-quality scan (cropped), tick labels hard to read.
- ข้อ 22: "ส่วนเบี่ยงเบนมาตรฐานเท่ากับ 2 และ 0.5 ต่อปี ตามลำดับ" kept as in the source.
- ข้อ 24: in the source graph the x-axis tick left of the origin is printed "2" (no minus sign,
  presumably $-2$). Cropped image keeps it as printed.
- ข้อ 29: data "-6, x, y, z, e": the last value is the letter e (typed in text font in the source).
  Kept as $e$; unclear whether it is a variable or a typo for another letter.
