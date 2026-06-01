# Setup

## macOS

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
