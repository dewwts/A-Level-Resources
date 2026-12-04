# Progress

Last updated: 2026-10-17
Template version: v1.0.0
Edition: question-only (no solution edition; see Math-2/CLAUDE.md)

## Goal
ข้อสอบ A-Level คณิตศาสตร์ 2 ปี 2569, question-only, at most 3 questions per page.

## Done
- 2026-10-17: all 30 questions transcribed from `references/alevel-math2-2569.pdf`
  (PDF pages 2 to 18; page 1 is the Pixelmath title page).
  - `content/2569/q001-015.tex`: ตอนที่ 1 heading + ข้อ 1 to 15.
  - `content/2569/q016-030.tex`: ข้อ 16 to 25, ตอนที่ 2 heading (new page), ข้อ 26 to 30 (mcq without choices).
- Cover: both parts with count and points as the source states them, plus "ใช้พื้นที่ว่างฯ".
- Figures: TikZ box plot (ข้อ 15), TikZ dot plot (ข้อ 16), pgfplots bar chart (ข้อ 19);
  booktabs tables (ข้อ 20, 22); conditions box in an untitled formulabox (ข้อ 5);
  cropped 300 dpi image `images/2569/q017.png` (scatter plot, values not exact).
- Build: 12 pages (cover + 11), zero errors, no overfull boxes. Pages: 1-3, 4-6, 7-9, 10-12,
  13-15, 16-18, 19-21, 22-24, 25, 26-28, 29-30.

## Reference coverage
- `references/alevel-math2-2569.pdf`: fully transcribed (ข้อ 1 to 30).

## Source issues (kept or fixed, for the user to check)
- ข้อ 5: the source has only 4 choices; transcribed as 4.
- ข้อ 26: the source prints $f(x) = b - a^2$ (checked at 400 dpi). As printed, $f$ is constant,
  so $f(0) = 0$ and $f(-1) = -1$ contradict each other. Probably meant $b - a^x$; kept as printed. Please confirm.
- ข้อ 14 choice 1: "6,000(1.24)^{21} + (1.24)^{22} + ... + (1.24)^{40}" has no opening bracket
  after 6,000; choice 3 has no "+" before 10,000. Both kept as printed.
- ข้อ 4: fixed "ณัชาไม่ขาดเรียน" to "ณัชชาไม่ขาดเรียน" (stem) and "ณิขา" to "ณิชา" (choice 2).
- Thai typos fixed: ข้อ 18 "ทุกเรียน" to "ทุเรียน", "ทุติยถูมิ" to "ทุติยภูมิ";
  ข้อ 19 "แหน่งหนึ่ง" to "แห่งหนึ่ง", "รวยรวม" to "รวบรวม"; ข้อ 28 "ลูกค่า" to "ลูกค้า".
- ข้อ 19 bar chart: source uses hatch patterns per region; redrawn with three shades of blue (same values and legend).

## In progress
- (none)

## Open questions for the user
- ข้อ 26 formula (see above).
