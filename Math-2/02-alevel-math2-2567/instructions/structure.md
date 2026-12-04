# Structure and build

## Where documents live

```
<repo>/
├── template/latex/portrait/          the template (this folder's origin)
└── <subject>/                        math, physics, chemistry, drawing
    ├── <NN>-<topic>-solution/        solution (teacher) edition: content is written HERE
    └── <NN>-<topic>/                 student edition: generated from the solution folder
```

Folder names are English kebab-case, e.g. `math/01-real-numbers-solution/` and `math/01-real-numbers/`.

## Inside a document folder

```
<document>/
├── main.tex            entry point: class options, metadata, \input list
├── content/            one .tex file per chapter, named NN-topic.tex
├── images/             pictures; subfolders per chapter are fine (images/ch01/...)
├── components/         the template (pixelmath.cls, pm-*.sty, pixelmath-config.tex)
├── assets/             logo.png, watermark.png, footer.png
├── fonts/<Family>/     font files and their licence, e.g. fonts/IBMPlexSansThai/
├── references/         source material to build content from (committed; private repo)
├── instructions/       these rules
├── context/            AI progress log (see context/README.md)
├── .latexmkrc          build settings
└── build/              output; only main.pdf is committed (aux files are git-ignored)
```

## Build

Always run `latexmk` **inside** the document folder. From the repo root:

```
cd math/01-real-numbers-solution && latexmk     # build/main.pdf
latexmk -pvc                                     # (inside the folder) rebuild on every save
latexmk -C                                       # (inside the folder) clean build/
```

- Do not use `latexmk -cd <path>` from the root: it skips the folder's `.latexmkrc` and fails
  with "pixelmath.cls not found".
- XeLaTeX only. `pdflatex`/`lualatex` stop with an error on purpose (Thai word breaking needs XeTeX).
- `.latexmkrc` adds `components/` to the TeX search path. Running plain `xelatex main.tex`
  will not find `pixelmath.cls`; always use `latexmk`.
- A build is clean when `build/main.log` has no `!` errors and no `Overfull \hbox` worth fixing.
- `build/main.pdf` is committed. Rebuild both editions right before every commit so the PDFs
  match the source.

## Starting a new document

1. Copy the whole `template/latex/portrait/` folder, except `build/`, to
   `<subject>/<NN>-<topic>-solution/`.
2. In its `main.tex`, change the `\documentclass` line (the first line after the header
   comment, not the examples inside the comment) to `\documentclass[solutions]{pixelmath}`.
3. Set `\title`, `\solutiontitle`, `\subtitle`, `\headertitle`, `\partlabel` in `main.tex`.
4. Delete `content/*.tex` and `images/demo/`, add your own chapters and update the `\input` list.
5. Replace the cover `instructions` block (or delete it).
6. In `references/`, delete the template's design PDFs (`cu-ent_*.pdf`) and empty the table in
   `references/README.md`; put the document's source files there instead.
7. Reset `context/progress.md`: keep the headings, clear the content under each, set
   `Last updated`, `Template version` (from `components/pixelmath.cls`) and `Edition: solution`.
8. Build and check the cover.

## Student vs solution edition

Two folders, same template, same content; only the class option differs.

- The **solution folder** (`<name>-solution/`) is the only place content is written or fixed.
- The **student folder** (`<name>/`) is generated from it, only when the user asks:
  - First time: copy the whole solution folder, except `build/`, to `<name>/`, and set
    `Edition: student (generated from <name>-solution)` in its `context/progress.md`.
  - Every time: replace the student folder's `content/`, `images/` and `references/` wholesale
    with the solution folder's (so deleted files don't linger), copy `main.tex` over, then set
    its `\documentclass` line to `\documentclass{pixelmath}`. `\solutiontitle` may stay; the student edition ignores it.
    Do not touch the student folder's `components/` or `context/`.
  - Build both folders and check both PDFs.
- Never edit content in the student folder directly. If you find a mistake there, fix it in the
  solution folder and regenerate.

## Template upgrades

Each copy is independent. To take a newer template, re-copy `components/` from
`template/latex/portrait/` and rebuild. Compare versions with the `\ProvidesClass`
line in `components/pixelmath.cls` and read `CHANGELOG.md`.

## VS Code (local setup, not committed)

`.vscode/` is git-ignored. Open the **repo root** in VS Code and create
`<repo>/.vscode/settings.json` with the content below. One file serves every document:
LaTeX Workshop runs `latexmk` in the folder of the document being built, so each folder's
`.latexmkrc` applies. Without it, LaTeX Workshop's default recipe uses pdflatex and fails on Thai.

```json
{
  "latex-workshop.latex.recipes": [
    { "name": "latexmk (xelatex)", "tools": ["latexmk-xelatex"] }
  ],
  "latex-workshop.latex.tools": [
    {
      "name": "latexmk-xelatex",
      "command": "latexmk",
      "args": ["-xelatex", "-synctex=1", "-interaction=nonstopmode", "-file-line-error", "%DOC%"],
      "env": {}
    }
  ],
  "latex-workshop.latex.outDir": "%DIR%/build",
  "latex-workshop.latex.rootFile.useSubFile": false
}
```
