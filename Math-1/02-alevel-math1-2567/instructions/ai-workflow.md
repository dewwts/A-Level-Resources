# AI workflow

## Every session

1. Read `CLAUDE.md`, this folder (see `README.md` for order) and `context/progress.md`.
2. Confirm what the user wants done in this session before large edits.
3. Work in `content/` and `images/` (and `main.tex` metadata / `\input` list).
4. Build with `latexmk` run inside this folder (from the repo root: `cd <doc> && latexmk`) and
   **look at the pages you changed** (render to PNG if needed).
   Zero errors is required; do not report "done" from a log alone.
5. Update `context/progress.md` (see `context/README.md`) before ending.
6. Never commit or push unless asked. When asked, follow the Git rules in the repo-root
   `CLAUDE.md` (subject branch, rebuild both editions first, pull request into `main`).

## Using references/

- `references/` holds source PDFs, docs or notes the user wants turned into content.
- Transcribe faithfully: numbers, answers, units and wording of questions must match the source.
  If the source is unreadable or ambiguous, ask; never invent a value or an answer.
- When a question has no answer in the source, leave it without `\correct` (the answer key shows "–")
  and note it in `context/progress.md` under open questions.
- Record which reference pages you have covered in `context/progress.md`.

## Boundaries

- Do not edit `components/` inside a document folder. If the template needs a change,
  tell the user; template work is done in `template/latex/portrait/` on `feat/template`.
- Use only the commands in `components.md`. Do not add ad-hoc styling (`\textbf` headings,
  manual `\vspace` spacing, raw `tcolorbox`, custom colours). If something is missing,
  ask for a template change instead.
- Write content only in the solution folder. The student folder is regenerated from it on
  request (procedure in `structure.md`); never edit its content directly.

## Tool tips

- Prefer exact-string edits over `sed` on `.tex` files: Thai UTF-8 text plus backslashes has
  corrupted files before (e.g. `\LARGE` became `\arge`). If you must use `sed`, grep-verify after.
- To check pages visually: `pdftoppm -r 60 -png build/main.pdf <outdir>/p`, with `<outdir>`
  outside the repo (a temp folder) so the PNGs are not committed.
