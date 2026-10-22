# Blue Template

`blue_template.tex` is a reusable 16:9 Beamer deck for scientific talks. Its
visual system is based on the AnnotationGains experiment presentation and the
PhD research retrospective: navy title bars, a color-vision-deficiency-safe
blue palette, restrained green/orange accents, compact evidence layouts,
minimal full-field section transitions, and a scalable progress rule.

## Start A Presentation

From the `LatexTemplates` repository:

```bash
./template -blue
latexmk -pdf -interaction=nonstopmode -halt-on-error blue_template.tex
```

The helper copies these files into the current directory without overwriting
existing files:

- `blue_template.tex`: editable example deck;
- `beamerthemeBlueTemplate.sty`: reusable theme package;
- `BLUE_TEMPLATE_README.md`: this quick reference.

You can also copy the `.tex` and `.sty` files manually. Keep them in the same
directory, then load the theme with:

```tex
\documentclass[aspectratio=169,10pt]{beamer}
\usetheme{BlueTemplate}
```

## Core Commands

```tex
\setbluelabel{Research presentation}
\setblueclosing{Questions?}
\bluesource{Source: ...}
\blueemphasis{One sentence that sharpens the interpretation.}
\bluequestion{The scientific question.}
\bluebadge[BTGreen]{Validated}
\bluemetric[BTOrange]{0.87}{primary metric}
\bluesafefigure[0.90\linewidth]{figure.pdf}{Caption text}
\bluefullfigure[2]{multipage_figure.pdf}
```

The theme automatically inserts a section transition whenever `\section{...}`
is used. Remove or comment the `\AtBeginSection` line in the `.sty` file if a
deck should not use automatic transitions.

## Palette

- `BTNavy`: titles and section transitions;
- `BTBlue`: primary structure and neutral emphasis;
- `BTGreen`: validated or favorable evidence;
- `BTOrange`: warnings, uncertainty, or active comparisons;
- `BTMuted`, `BTLine`, and `BTGray`: supporting text and separators.

Use color to encode meaning, not decoration. The main deck should remain
legible when printed in grayscale and should not rely on red/green contrast
alone.
