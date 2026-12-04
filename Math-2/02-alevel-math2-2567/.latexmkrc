# Build with:  latexmk        (or latexmk -pvc to rebuild on save)
# XeLaTeX is required (Thai word breaking). Output goes to build/.
$pdf_mode = 5;                      # 5 = xelatex
$out_dir  = 'build';
$xelatex  = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
@default_files = ('main.tex');
ensure_path('TEXINPUTS', './components//');   # find pixelmath.cls and pm-*.sty
