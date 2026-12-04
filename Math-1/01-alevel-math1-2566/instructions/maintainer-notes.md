# Maintainer notes (template work only)

Read before changing anything in `components/`. Template changes are made in
`template/latex/portrait/` on the `feat/template` branch; bump the version in
`pixelmath.cls` and add a `CHANGELOG.md` entry.

## Module map

| File | Responsibility |
| --- | --- |
| `pixelmath.cls` | options, `\pmsetup` keys, metadata commands, loads modules in order |
| `pixelmath-config.tex` | brand values: fonts, assets, colours, Thai labels |
| `pm-fonts.sty` | fontspec (no-math), polyglossia Thai, line breaking |
| `pm-layout.sty` | geometry, paragraphs/lists, header, footer band, watermark, cover |
| `pm-headings.sty` | titlesec styles, orphan protection |
| `pm-boxes.sty` | `formulabox` (the only colour box), also used for the วิธีทำ solution box |
| `pm-figures.sty` | graphicx, tables, TikZ/pgfplots, `\pmimage`, `\pmfigure` |
| `pm-mcq.sty` | `mcq`, `\choice`, `solution`, `problemset`, answer key (expl3) |

Regression test: the template's own `main.tex` uses every component. After any change, rebuild
both demo PDFs (both are committed) and check every page visually:

```
cd template/latex/portrait
latexmk                                                    # build/main.pdf (student)
# build/main-solution.pdf (teacher); run 3 times so the TOC and page refs settle:
TEXINPUTS="./components//;" xelatex -synctex=1 -interaction=nonstopmode -output-directory=build \
  -jobname=main-solution "\PassOptionsToClass{solutions}{pixelmath}\input{main}"
```

`main-solution.pdf` exists only in the template (a showcase). Documents don't need it: their
teacher edition is its own `-solution` folder with its own `build/main.pdf`.

## Decisions and known pitfalls

- **XeLaTeX only.** Thai needs ICU word segmentation (`\XeTeXlinebreaklocale "th"`). TeX
  hyphenation must also be disabled (`\hyphenpenalty=10000`, huge `\lefthyphenmin`), otherwise
  words still split mid-syllable with "-". Both are required.
- **Ragged-right by default.** Justified Thai stretches spaces badly on short lines. The
  `justified` option exists for A/B testing.
- **Math is Computer Modern**: fontspec is loaded with `no-math`; do not add `unicode-math`.
- **Polyglossia needs a Thai-capable `\ttfamily`**, so the mono font is set to the text font.
- **Footer/watermark** are drawn in the kernel `shipout/background` hook (origin top-left,
  y downwards), switched off on the cover via `\ifpm@decorate`. The footer is `\paperwidth`
  wide so it bleeds edge to edge.
- **Watermark opacity** uses TikZ (`transparent` does not work under XeLaTeX). pgf flushes the
  PDF resources a page needs inside its own `shipout/background` hook (label `pgfrcs`). Our
  background code is labelled `pm-layout` and ordered before it with `\DeclareHookRule`;
  without that rule the first decorated page shows the watermark solid black. Keep the rule.
- **Page numbers**: the cover uses `\pagenumbering{Alph}` (unique hyperref anchors), content
  restarts at arabic 1. `\tableofcontents` is wrapped so its pages are roman and arabic restarts
  at 1 after it. The header shows the current page only (no total).
- **Header alignment**: logo and text are both wrapped in `$\vcenter{\hbox{...}}$`; if the logo
  height changes, check `headheight` in geometry.
- **`\pmsetup{...}`**: no blank lines inside the argument (they become `\par` in key names).
- **mcq internals**: choices are stored and typeset at `\end{mcq}`; the answer record must be
  written before `\end{list}` closes its group, or the correct index is lost.
- **`formulabox` must look exactly like `references/cu-ent_math_v0.pdf` p.3** (user requirement).
  With base colour `gray` the derived shades (`!6`, `!50!black`, `!60!black`) equal the old
  values; compare side by side after any change to `pm-boxes.sty`.
- **Bold = SemiBold**: true Bold looked too heavy in Thai body text.
- Chapter/section titles use `\Large`/`\large`; only the cover title is `\LARGE`.
- MiKTeX: if LaTeX Workshop reports "Recipe terminated" with a MiKTeX update nag, run `mpm --update` once.
