# Changelog

The template version is declared in `components/pixelmath.cls` (`\ProvidesClass`).
Documents are copies of the template, so the version in a document's `pixelmath.cls`
tells you which template it was built from. To upgrade a document, re-copy `components/`
(keep the document's own `pixelmath-config.tex` changes, if any) and rebuild.

## v1.0.0 — 2026-10-17

First release, rebuilt from the original single-file version (`references/cu-ent_math_v0.pdf`).

- Split into a class (`pixelmath.cls`) and modules: fonts, layout, headings, boxes, figures, mcq.
  Brand settings live in `pixelmath-config.tex`.
- XeLaTeX via `latexmk`, output in `build/`.
- Fonts load from `fonts/` (no installation): IBM Plex Sans Thai, bold = SemiBold,
  headings = Medium. Math uses the default Computer Modern.
- Layout follows `references/cu-ent_mock_test_02.pdf`: clean cover (no header, footer or
  watermark, not counted), header `title | part | หน้า X`, full-bleed footer band, rotated watermark.
- Contents pages are numbered in roman (`หน้า i`); the content starts at หน้า 1.
- `\solutiontitle{...}`: separate cover/PDF title for the teacher edition; default is
  `\title` + " (เฉลย)" (`solution-title-suffix` key).
- Real `\chapter`/`\section` with built-in orphan protection.
- One colour box, `formulabox` (`[title][colour]`, both optional, breakable), matching the
  original design (p.3 of `cu-ent_math_v0.pdf`); colour configurable globally (`pmboxcolor`) or per box.
- `mcq`: blue circled bold 1–5 choices, automatic layout, image choices; `solution` (วิธีทำ box);
  `problemset` with an automatic answer key; `solutions` class option for the teacher edition.
