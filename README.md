# Resume

XeLaTeX source for Michael DeWitt's resume. Built from the
[Freeman Curriculum Vitae](http://www.LaTeXTemplates.com) template.

## Files

```
cv_3.tex          — main document
structure.tex     — layout, fonts, and custom commands
fonts/            — font files (EBGaramond, FontAwesome, Freebooter Script)
```

## macOS Setup

Install [MacTeX](https://www.tug.org/mactex/) (full TeX Live distribution, ~5 GB):

```sh
brew install --cask mactex
```

Then reload your shell so the TeX binaries are on your PATH:

```sh
eval "$(/usr/libexec/path_helper)"
```

### Minimal install (BasicTeX)

If you prefer a smaller footprint, install BasicTeX (~100 MB) and add the
required packages via `tlmgr`:

```sh
brew install --cask basictex
eval "$(/usr/libexec/path_helper)"
sudo tlmgr update --self
sudo tlmgr install \
  collection-xetex \
  paracol \
  titlesec \
  supertabular \
  enumitem \
  etoolbox \
  libertine \
  xcolor \
  hyperref \
  fancyhdr \
  geometry
```

## Building

Run XeLaTeX from the repository root (run twice for stable cross-references):

```sh
xelatex cv_3.tex
xelatex cv_3.tex
```

The output is written to `cv_3.pdf`.

To clean up build artifacts:

```sh
rm -f cv_3.aux cv_3.log cv_3.out
```
