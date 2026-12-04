# Progress

Last updated: 2026-10-17
Template version: v1.0.0
Edition: question-only (no solution edition; see Math-1/CLAUDE.md)

## Goal
ข้อสอบ A-Level คณิตศาสตร์ 1 ปี 2568, question-only, at most 3 questions per page.

## Done
- All 30 questions transcribed: `content/2568/q001-015.tex`, `content/2568/q016-030.tex`,
  input from `content/01-exam-2568.tex`. No answers, no solutions.
- ตอนที่ 1 (ข้อ 1 ถึง 25, ปรนัย 5 ตัวเลือก) and ตอนที่ 2 (ข้อ 26 ถึง 30, ระบายตัวเลข, `mcq`
  without choices) as `\section*`; ตอนที่ 2 starts on a new page.
- Layout: `\vfill` after every question, `\clearpage` after every 3rd question. Pages: cover +
  11 content pages (12 total); ข้อ 25 is alone on its page because ตอนที่ 2 starts fresh.
- Figures: ข้อ 24 (graphs of f and g) and ข้อ 25 (graph of f with tangent line) are freehand
  curves, cropped at 300 dpi to `images/2568/q024.png`, `q025.png`. No TikZ figures.
  ข้อ 22 table retyped with booktabs; matrices (ข้อ 8, 9) retyped.
- Cover: part breakdown from the source plus "ใช้พื้นที่ว่างในแต่ละหน้าเป็นที่ทดได้".
- Build: zero errors; questions per page checked with pdftotext; pages compared with the source.

## Reference coverage
- `references/alevel-math1-2568.pdf`: page 1 is the Pixelmath title page (not transcribed),
  pages 2 to 17 = ข้อ 1 to 30, fully covered.

## Open questions for the user
- ตอนที่ 1 has no heading and no points in the source. The heading and cover line were written
  as "ตอนที่ 1 แบบปรนัย 5 ตัวเลือก จำนวน 25 ข้อ (ข้อที่ 1-25)" (following the ตอนที่ 2 heading
  wording) without points. Add the points (e.g. ข้อละ 3 คะแนน) only if the user confirms them.
- Source typos fixed: ข้อ 2 "ประพจน์ใดข้อใด" to "ประพจน์ในข้อใด"; ข้อ 16 "เป้นจุด" to "เป็นจุด";
  ข้อ 19 "ค่าเฉลี่ยนเลขคณิต" (twice) to "ค่าเฉลี่ยเลขคณิต"; ข้อ 21 number "21.." to "21.";
  ข้อ 30 "ครึ่งวีน" to "ครึ่งวัน"; ข้อ 6 "f o g" typeset as $f \circ g$.
- Kept as in the source: ข้อ 4 choice 1 "หงายที่จุดยอดที่" (no "มี", unlike choice 2);
  ข้อ 12 "อีก 1,000 ตอนต้นปีที่ 2" (no "บาท"); ข้อ 17 both "ปลดล็อค" and "ปลดล็อก".
- No unreadable items.
