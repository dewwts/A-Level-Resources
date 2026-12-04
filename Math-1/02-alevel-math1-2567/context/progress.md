# Progress

Last updated: 2026-10-17
Template version: v1.0.0
Edition: question-only (no solution edition; see Math-1/CLAUDE.md)

## Goal
ข้อสอบ A-Level คณิตศาสตร์ 1 ปี 2567, question-only, at most 3 questions per page.

## Done
- All 30 questions transcribed: `content/2567/q001-015.tex`, `content/2567/q016-030.tex`,
  input from `content/01-exam-2567.tex`.
  - ตอนที่ 1 (ข้อ 1 ถึง 25): 5-choice MCQ, ข้อละ 3 คะแนน รวม 75 คะแนน.
  - ตอนที่ 2 (ข้อ 26 ถึง 30): ระบายตัวเลข, `mcq` without choices, ข้อละ 5 คะแนน รวม 25 คะแนน.
- Cover instructions: 30 ข้อ, the two parts as the source states them, "ใช้พื้นที่ว่าง...".
- Figures: ข้อ 19 (graph of $f$) and ข้อ 30 (normal curve) redrawn in TikZ; the $z$ table in
  ข้อ 30 uses booktabs. No cropped images (`images/2567/` is empty).
- Layout: 12 pages (cover + 11). Questions per page: 1-3, 4-6, 7-9, 10-12, 13-15, 16-18,
  19-21, 22-24, 25 (alone: ตอนที่ 2 starts a new page), 26-27, 28-30.
- Build: `latexmk`, zero `!` errors, no overfull boxes; pages checked against the source.

## In progress
- (none)

## Reference coverage
- `references/alevel-math1-2567.pdf` (17 pages): p.1 is the Pixelmath title page (not copied),
  pp.2 to 17 hold ข้อ 1 to 30; all transcribed.

## Source issues (transcribed as printed unless noted)
- ข้อ 2: choices 2 and 4 are printed identically, $(p \wedge q) \to ({\sim}p \to r)$.
  Kept both as printed; one of them is probably a source typo.
- ข้อ 6: the source gives $n[(A \cup B) \cup C] = 7$ together with $n(A \cup B) = 20$, which
  cannot both hold ($(A \cup B) \cup C \supseteq A \cup B$). Kept as printed; the intended set
  (for example $(A \cap B) \cup C$) is unknown.
- ข้อ 10: wording "สำหรับทุกเมื่อ $x \neq -4, 1$" kept as printed (probably "สำหรับทุก $x$ เมื่อ ...").
- ข้อ 12: "ฟจน์ทั่วไป" fixed to "พจน์ทั่วไป" (obvious typo).
- ข้อ 14: choice 4 printed as "cosecθ"; typeset as $\operatorname{cosec}\theta$.
- ข้อ 26: "ปากกาแกพสลัก" fixed to "ปากกาแกะสลัก" (obvious typo). "เพื่อให้เกิดรอบเป็นรูปวงรี"
  kept as printed (probably "รอย").
- ข้อ 19: the graph is a sketch (not to scale); redrawn with the same labelled points
  $(0, 5)$, $(2, 0)$, $(4, -2)$ and the same shape.

## Open questions for the user
- ข้อ 2 and ข้อ 6: confirm the intended wording against the official paper if available.
