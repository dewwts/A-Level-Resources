# Progress

Last updated: 2026-10-17
Template version: v1.0.0
Edition: question-only (no solution edition; see Math-2/CLAUDE.md)

## Goal
ข้อสอบ A-Level คณิตศาสตร์ 2 ปี 2568, question-only, at most 3 questions per page.

## Done
- All 30 questions transcribed: `content/2568/q001-015.tex`, `content/2568/q016-030.tex`,
  input from `content/01-exam-2568.tex`.
  - ตอนที่ 1 (ข้อ 1 ถึง 25): MCQ, 5 choices each, in source order.
  - ตอนที่ 2 (ข้อ 26 ถึง 30): `mcq` without choices, starts on a new page.
- Cover instructions: the two parts as the source states them (count, points), then
  "ใช้พื้นที่ว่างในแต่ละหน้าเป็นที่ทดได้". The source states no time limit, so none is given.
- Layout: `\vfill` after every question, at most 3 per page. Pages: 1-3, 4-6, 7-9, 10-12,
  13-15, 16-18, 19-21, 22-23 (the box plot question is long), 24-25, then ตอนที่ 2: 26-28, 29-30.
  12 PDF pages in total (cover + 11).
- Figures: ข้อ 19 grid redrawn in TikZ (exact); ข้อ 23 box plot cropped at 300 dpi to
  `images/2568/q023.png` (quartiles of both boxes are not on grid lines, so not exact enough
  to redraw). Tables (ข้อ 22, 24, 25, 28) in booktabs.
- Build: `latexmk` with zero `!` errors; pages checked against the source.

## Reference coverage
- `references/alevel-math2-2568.pdf` (17 pages): page 1 Pixelmath cover (not transcribed),
  pages 2 to 17 = ข้อ 1 to 30, all covered.

## Source typos fixed (obvious only)
- ข้อ 1: "ครอบครัวหน่ง" to "ครอบครัวหนึ่ง".
- ข้อ 12 ตัวเลือกที่ 1: "1,683,16 บาท" to "1,683.16 บาท" (comma typed for the decimal point;
  the other choices all use two decimals).
- ข้อ 13: "ดอกเบี่ย" to "ดอกเบี้ย".
- ข้อ 14: "45,52" to "45, 52".
- ข้อ 18: "ประตูที่มีหลายเลข $q$" to "หมายเลข $q$".
- ข้อ 21: "ข้อมูลชุดที่= 1" (stray "=", all five lines) to "ข้อมูลชุดที่ 1"; ตัวเลือกที่ 4
  "ข้อมูลขุดที่ 4" to "ข้อมูลชุดที่ 4".
- ข้อ 29: "ที่ไม่ซ้ำกันเลขจาก 1, 2, 4, 6, 8, 9" to "ที่ไม่ซ้ำกัน เลือกจาก ..." (reads as a typo
  for เลือก; please confirm).

## Open questions for the user
- ข้อ 13 ตัวเลือกที่ 3: "กู้ธนาคาร A 50,000 บาท และกู้ธนาคาร B 70,000 บาท" adds up to 120,000,
  not 100,000. Kept exactly as the source; possibly 50,000 + 50,000 was meant.
- ข้อ 14 ตัวเลือกที่ 4 and 5 are kept word for word ("การแจกแจงแบบ ค่าเฉลี่ย < มัธยฐาน = ฐานนิยม").
- ข้อ 29: see the "เลือกจาก" fix above.
