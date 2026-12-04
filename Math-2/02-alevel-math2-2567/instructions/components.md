# Components reference

Everything an author may use. Working examples of all of it live in `content/`.

## main.tex

```latex
\documentclass[<options>]{pixelmath}
\title{...}          % cover title, student edition (also PDF title)
\solutiontitle{...}  % cover title, teacher edition (optional; default: \title + " (เฉลย)")
\subtitle{...}       % cover subtitle (optional, shared by both editions)
\headertitle{...}    % short title in the page header (default: the cover title)
\partlabel{...}      % optional middle header field, e.g. ชุดที่ 2
\pmsetup{key=value}  % optional per-document override of pixelmath-config.tex keys
```

Class options: `solutions` (teacher edition), `justified` (instead of ragged-right),
`10pt` / `11pt` (default) / `12pt`.

The default suffix " (เฉลย)" is the `solution-title-suffix` key in `pixelmath-config.tex`.
The header is the same in both editions; for an edition-specific header use
`\headertitle{\IfSolutionsTF{teacher}{student}}`.

Header on content pages: `headertitle | partlabel | หน้า X`. The cover is not counted;
contents pages are numbered `หน้า i, ii, ...` and the first page after them is หน้า 1.

## Cover

```latex
\begin{coverpage}
  \begin{instructions}          % optional; [title] replaces "คำชี้แจง"
    \item ...
  \end{instructions}
\end{coverpage}
```

`\maketitle` gives a cover without the instructions block. The cover has no header, footer or watermark.

## Headings

`\chapter{...}` → "บทที่ N: ..." on a new page. `\section`, `\subsection` are numbered.
Starred forms (`\section*`) are unnumbered. `\tableofcontents` builds "สารบัญ".
Never fake a heading with `\textbf` or font-size commands.

## Text and math

- Plain text is IBM Plex Sans Thai; `\textbf` = SemiBold; `\emph` = slanted.
- Math: `$...$`, `\[ ... \]`, `align`, `\dfrac`, `\mathbb{R}` (amsmath/amssymb, Computer Modern).
- Thai inside math: `\text{...}`.
- Lists: `itemize`, `enumerate` (tight spacing preset; options via enumitem).

## Colour box

There is one box: `formulabox`, for theorems, key formulas and anything worth highlighting.

```latex
\begin{formulabox}[ทฤษฎีบทเศษเหลือ (Remainder Theorem)] ... \end{formulabox}  % title tab
\begin{formulabox} ... \end{formulabox}                                       % no title
\begin{formulabox}[Title][pmblue] ... \end{formulabox}                        % custom colour
```

- Default look: light grey background, dark grey frame, dark title tab at the top left.
- The second optional argument is a base colour; background, frame and tab are derived from it.
  To change the colour of every box, change `pmboxcolor` in `pixelmath-config.tex`.
- Boxes break across pages and stretch to the text width. Do not nest boxes.
- Anything can go inside, including images: `\pmimage` (centred), `\pmfigure` (captioned), or
  text beside a picture with two `minipage`s (`[c]{0.6\linewidth}` + `[c]{0.3\linewidth}`).
  Prefer images with a transparent background: a white background shows on the grey fill.
- Wrap each major theorem or formula block in its own box; don't box trivial one-line asides.

## Images, tables, diagrams

```latex
\pmimage[width=5cm]{ch01/graph}              % centred, no caption (default width .6\linewidth)
\pmfigure[height=4cm]{ch01/graph}{คำบรรยาย}  % numbered "รูปที่ N", stays in place
\includegraphics[width=3cm]{ch01/graph}      % inline, anywhere
```

Paths are relative to `images/`, without extension. Tables: `tabular` / `tabularx` with
`\toprule \midrule \bottomrule` (booktabs); use `table[H]` + `\caption` for a numbered table.
Diagrams: `tikzpicture` (libraries: arrows.meta, calc, positioning, shapes.geometric, angles, quotes)
and `axis` (pgfplots). Brand colour for lines: `pmblue`.

## Multiple-choice questions

```latex
\begin{problemset}[reset]        % reset: numbering restarts at 1 (default: continues)
  \begin{mcq}                    % [cols=N] forces N choices per row
    question text, may contain \pmimage{...}
    \choice{text or $math$}
    \correct\choice{right answer}
    \imgchoice[2.5cm]{ch01/view-a}
    \choice{...}                 % 1 to 5 choices
    \begin{solution} ... \end{solution}
  \end{mcq}
\end{problemset}
```

- Labels are blue circled 1–5. Auto layout: all in one row, else two columns, else one per line.
- Exactly one `\correct` per question (written before `\choice`/`\imgchoice`).
- Solution edition: correct circle is filled, `solution` boxes ("วิธีทำ") appear, and the
  "เฉลยคำตอบ" grid is printed at `\end{problemset}`. Student edition hides all of this.
- `problemset` options: `reset`, `key=false` (no answer key), `keycols=7`, `keyrows=10`.
- A `solution` outside an `mcq` (e.g. after an open-ended question) is printed in place.
- `\IfSolutionsTF{solution-only text}{student-only text}` for anything else edition-specific.
