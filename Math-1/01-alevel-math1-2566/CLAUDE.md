# CLAUDE.md

This folder is one Pixelmath LaTeX document (or the template it is copied from).

Before doing anything, read in this order:

1. `instructions/README.md`: index of the rules; follow its reading order.
2. `context/progress.md`: where the previous session stopped.

Authority when sources disagree: the actual `.tex` files > `instructions/` > `context/`.
`context/` is a log, never a source of truth.

Hard rules (details in `instructions/`):

- Build with `latexmk` only (XeLaTeX), run inside this folder (`cd <this folder> && latexmk`).
  A change is not done until it compiles with zero errors and you have looked at the affected pages.
- Never edit `components/` while working on a document. Template changes belong on the
  `feat/template` branch in `template/latex/portrait/`.
- Student and solution editions are separate folders. Write and fix content only in the
  solution folder; regenerate the student folder from it when asked (`instructions/structure.md`).
- Update `context/progress.md` at the end of every working session.
- Do not commit unless the user asks.
