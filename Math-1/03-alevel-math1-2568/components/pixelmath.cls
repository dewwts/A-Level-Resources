% =====================================================================
%  pixelmath.cls  —  Pixelmath course document class
%  Entry point for every document. Authors only touch main.tex/content;
%  brand-wide settings live in pixelmath-config.tex.
%  Version history: see CHANGELOG.md at the template root.
% =====================================================================
\NeedsTeXFormat{LaTeX2e}[2022/06/01]
\ProvidesClass{pixelmath}[2026/10/17 v1.0.0 Pixelmath course document class]

% ----- Engine guard: Thai word breaking needs XeTeX (ICU) ------------
\RequirePackage{iftex}
\RequireXeTeX

% ----- Class options --------------------------------------------------
%   solutions  : teacher edition (marks correct choices, shows solutions
%                and the answer key at the end of each problemset)
%   justified  : justified text instead of the default ragged-right
%   10pt/11pt/12pt : body size (default 11pt)
\newif\ifpm@solutions
\newif\ifpm@justified
\def\pm@size{11pt}
\DeclareOption{solutions}{\pm@solutionstrue}
\DeclareOption{justified}{\pm@justifiedtrue}
\DeclareOption{10pt}{\def\pm@size{10pt}}
\DeclareOption{11pt}{\def\pm@size{11pt}}
\DeclareOption{12pt}{\def\pm@size{12pt}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax

\edef\pm@loadclass{\noexpand\LoadClass[a4paper,\pm@size]{report}}
\pm@loadclass

% Public conditional for authors: \IfSolutionsTF{teacher text}{student text}
\newcommand\IfSolutionsTF[2]{\ifpm@solutions#1\else#2\fi}

\RequirePackage{etoolbox}
\RequirePackage{xcolor}

% ----- Configuration keys (\pmsetup{key=value, ...}) ----------------
\ExplSyntaxOn
\keys_define:nn { pixelmath }
  {
    font-name          .tl_gset:N = \pm@font@name,
    font-path          .tl_gset:N = \pm@font@path,
    font-extension     .tl_gset:N = \pm@font@ext,
    font-regular       .tl_gset:N = \pm@font@regular,
    font-bold          .tl_gset:N = \pm@font@bold,
    font-heading       .tl_gset:N = \pm@font@heading,
    font-heading-bold  .tl_gset:N = \pm@font@headingbold,
    logo               .tl_gset:N = \pm@logo,
    watermark          .tl_gset:N = \pm@watermark,
    footer             .tl_gset:N = \pm@footer,
    watermark-opacity  .tl_gset:N = \pm@wm@opacity,
    watermark-angle    .tl_gset:N = \pm@wm@angle,
    watermark-width    .tl_gset:N = \pm@wm@width,
    header-logo-height .tl_gset:N = \pm@head@logoheight,
    cover-logo-width   .tl_gset:N = \pm@cover@logowidth,
    chapter-name       .tl_gset:N = \pm@chaptername,
    solution-title     .tl_gset:N = \pm@solutiontitle,
    answerkey-title    .tl_gset:N = \pm@answerkeytitle,
    instructions-title .tl_gset:N = \pm@instructionstitle,
    solution-title-suffix .tl_gset:N = \pm@doctitle@suffix,
  }
\NewDocumentCommand \pmsetup { +m } { \keys_set:nn { pixelmath } {#1} }
\ExplSyntaxOff

% ----- Per-document metadata (set in main.tex) -----------------------
%   \title{...}          cover title, student edition (standard LaTeX)
%   \solutiontitle{...}  cover title, teacher edition
%                        (default: \title + space + solution-title-suffix)
%   \subtitle{...}       cover subtitle
%   \headertitle{...}    short title in the page header (default: the cover title)
%   \partlabel{...}      optional middle header field, e.g. ชุดที่ 2
\def\pm@subtitle{}
\def\pm@doctitle@solution{}
\def\pm@headertitle{}
\def\pm@partlabel{}
\newcommand\subtitle[1]{\def\pm@subtitle{#1}}
\newcommand\solutiontitle[1]{\def\pm@doctitle@solution{#1}}
\newcommand\headertitle[1]{\def\pm@headertitle{#1}}
\newcommand\partlabel[1]{\def\pm@partlabel{#1}}
% In the teacher edition \@title is swapped before hyperref reads it,
% so the cover, the PDF metadata and the header fallback all follow.
\AtBeginDocument{%
  \ifpm@solutions
    \ifx\pm@doctitle@solution\@empty
      \expandafter\def\expandafter\@title\expandafter{\@title\space\pm@doctitle@suffix}%
    \else
      \let\@title\pm@doctitle@solution
    \fi
  \fi
  \ifx\pm@headertitle\@empty\let\pm@headertitle\@title\fi}

% ----- Brand defaults, then modules (order matters) ------------------
\input{pixelmath-config.tex}

\RequirePackage{pm-fonts}     % Thai text font, CM math, line breaking
\RequirePackage{pm-layout}    % page geometry, cover, header, footer, watermark
\RequirePackage{pm-headings}  % chapter/section styles
\RequirePackage{pm-boxes}     % semantic colour boxes
\RequirePackage{pm-figures}   % images, tables, TikZ
\RequirePackage{pm-mcq}       % MCQ, solutions, answer keys

\RequirePackage[hidelinks,pdfusetitle,bookmarksnumbered]{hyperref} % keep last
% pdfusetitle grabs \@title too early for the teacher-edition swap above;
% set the PDF title again once \@title is final.
\AtBeginDocument{\hypersetup{pdftitle={\@title}}}

\endinput
