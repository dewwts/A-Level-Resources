# CLAUDE.md (Math-2/)

ข้อสอบจริง A-Level คณิตศาสตร์ 2 แยกเป็นหนึ่งเอกสารต่อหนึ่งปี. Same rules as `posn-com/CLAUDE.md`
(question-only, page layout, transcription, checks) except where this file says otherwise.
Rules here override the repo-root `CLAUDE.md` and the template's `instructions/` for this folder.

## Documents

- `Math-2/NN-alevel-math2-<year>/`, NN in year order (2566 = 01, 2567 = 02, ...).
- Source: `Math-2/Math_Alevel2_<yy>.pdf` (Pixelmath's typed copy, one file per year; never
  edit or move them). Copied whole into the document's `references/alevel-math2-<year>.pdf`.
- Question-only: `\documentclass{pixelmath}`, no `\solutiontitle`, no answers, no "เฉลย".
- Cover: `\title{ข้อสอบ A-Level คณิตศาสตร์ 2 ปี <year>}`, no `\subtitle`,
  `\headertitle{A-Level คณิตศาสตร์ 2}`, `\partlabel{ปี <year>}`. Instructions list the parts
  as the source states them (count, points), then "ใช้พื้นที่ว่างในแต่ละหน้าเป็นที่ทดได้".
  Do not copy the source's Pixelmath header/footer lines ("ข้อสอบจริง Alevel ... | <year>").

## Format of each year

- 30 ข้อ: ตอนที่ 1 ปรนัย 5 ตัวเลือก (ข้อ 1 ถึง 25) and ตอนที่ 2 ระบายตัวเลข (ข้อ 26 ถึง 30).
  Each part is a `\section*` with the source's wording; ตอนที่ 2 starts on a new page.
- Choices in the source are numbered 1 to 5; map them to `\choice` in order.
- ตอนที่ 2 questions are `mcq` without choices (same as posn-com 2568), followed by `\vfill`.
- Files: `content/<year>/q001-015.tex`, `q016-030.tex`, input from `content/01-exam-<year>.tex`.
- At most 3 questions per page, `\vfill` after every `\end{mcq}`, `\clearpage` after every 3rd.
- Letter references to choices are rewritten as "ตัวเลือกที่ N". Statement labels inside a
  question (ก), ข), ค)) stay: they label statements, not choices.

## Source quirks

- The text layer is good for Thai but math is broken (exponents and fractions come out as
  stray symbols). Read math from rendered images (`pdftoppm -r 150`, zoom `-r 300`).
- Figures (graphs, geometry, tables, Venn diagrams): TikZ/pgfplots when exact, else crop at
  300 dpi into `images/<year>/qNNN.png`. Ignore the Pixelmath logo/watermark images.

## Status

| Year | Folder | Status |
| --- | --- | --- |
| 2566 | `01-alevel-math2-2566` | done |
| 2567 | `02-alevel-math2-2567` | done |
| 2568 | `03-alevel-math2-2568` | done |
| 2569 | `04-alevel-math2-2569` | done |

Git: branch `feat/alevel-math` (shared by Math-1 and Math-2). Commit only when asked.
