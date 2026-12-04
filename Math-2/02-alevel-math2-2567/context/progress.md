# Progress

Last updated: 2026-10-17
Template version: v1.0.0
Edition: question-only (no solution edition; see Math-2/CLAUDE.md)

## Goal
ข้อสอบ A-Level คณิตศาสตร์ 2 ปี 2567, question-only, at most 3 questions per page.

## Done
- All 30 questions transcribed: `content/2567/q001-015.tex`, `content/2567/q016-030.tex`,
  input from `content/01-exam-2567.tex`. ตอนที่ 1 = ข้อ 1 to 25 (5 choices each),
  ตอนที่ 2 = ข้อ 26 to 30 (mcq without choices), each part a `\section*` with the source wording.
- Cover lists the source's part breakdown (25 ข้อ x 3 คะแนน = 75, 5 ข้อ x 5 คะแนน = 25).
- Layout: 12 pages (cover + 11). Pages hold 3 questions each, except p.10 (ข้อ 25 alone,
  end of ตอนที่ 1) and p.12 (ข้อ 29 to 30). ตอนที่ 2 starts on a new page.
- Figures: ข้อ 2 Venn diagram in TikZ. Tables (booktabs): ข้อ 19, 24, 25. ข้อ 23 stem-and-leaf
  plots as `array`. No cropped images.
- Build: `latexmk`, zero `!` errors; pages compared against the source.

## Reference coverage
- `references/alevel-math2-2567.pdf`: pages 2 to 17 (ข้อ 1 to 30) fully transcribed. Page 1 is
  the Pixelmath title page (not copied).

## Source issues (transcribed as in the source unless noted)
- ข้อ 6: choices 1 and 3 print `(1.2)` and `(2.∞)` (full stop for comma); fixed to $(1, 2)$ and
  $(2, \infty)$ as obvious typos.
- ข้อ 9: $f(x) = 200x$ for $x \le 0$, $150x$ for $x > 0$ as printed. The condition `x ≤ 0`
  looks wrong (with it every purchase costs $150x$); the real exam probably had another bound
  (e.g. 100). Not changed. Also "ใบเฟิร์น" vs "เฟิร์น" kept as printed.
- ข้อ 10: the stem says "ดังรูป" (rugby ball split into 4 parts) but the source has no figure.
  Nothing drawn; a figure is needed from the original exam.
- ข้อ 11: "ห้องต้อมีคนพัก" fixed to "ห้องต้องมีคนพัก".
- ข้อ 14: first rule says "6% ทบต้นทุกเดือน" without "ต่อปี" (second rule says "1.2% ต่อปี").
  Kept as printed.
- ข้อ 17: choice 5 has no "บาท" in the source (the other four do). Kept as printed.
  The three conditions are numbered 1. 2. 3. in the source; printed as 1) 2) 3) so they are not
  confused with the choice numbers.
- ข้อ 20: choices 3 and 4 are both "4 คน" in the source (one is probably 3 คน). Kept as printed.
- ข้อ 21: statement ก) "คนไทยที่การตอบแบบสำรวจ" kept as printed; "วัคซัน" fixed to "วัคซีน".
- ข้อ 23: "เปอร์เซนไทล์" kept as printed.
- ข้อ 25: $a$ is "ร้อยละของนักเรียนที่ดื่มโกโก้ต่อนักเรียนที่ดื่มโกโก้ทั้งหมด" (no ชาย/หญิง, unlike $b$),
  same for $c$; as printed, $a$ and $c$ would be 100. Probably missing "ชาย" or "หญิง". Not changed.
- ข้อ 27: mixes "เหรียญสองบาท" and "เหรียญ 2 บาท" as in the source.

## Open questions for the user
- ข้อ 9 condition, ข้อ 10 missing figure, ข้อ 20 duplicate choice, ข้อ 25 definitions of $a$, $c$:
  check against the original exam paper if available.
