# Constructive Spiking Neural Networks for Simulations of Neuroplasticity

LaTeX source for Toby Asher Lightheart's PhD thesis:

> Constructive Spiking Neural Networks for Simulations of Neuroplasticity  
> PhD in Engineering, The University of Adelaide, February 2018

This repository preserves the final thesis source and rendered PDF.

## Contents

- `thesis.tex` — main LaTeX entry point.
- `thesis.pdf` — final rendered thesis PDF.
- `00_frontmatter/` through `08_discussion/` — thesis chapters and front/back matter.
- `99_backmatter/references_tl_thesis02.bib` — bibliography.
- `latex/` — thesis class, macros, and style files.

## Building

A full TeX distribution is required. The original thesis uses a pdflatex/BibTeX-era workflow and custom class/style files included in this repository.

Typical build sequence:

```bash
pdflatex thesis.tex
bibtex thesis
pdflatex thesis.tex
pdflatex thesis.tex
```

If `latexmk` is available, this may also work:

```bash
latexmk -pdf thesis.tex
```

The repository intentionally keeps `thesis.pdf` as a reference rendering, so the source can still be read even if a local TeX environment differs from the original build setup.

## Citation

A machine-readable citation file is provided in `CITATION.cff`. A plain-text citation is:

```text
Lightheart, Toby Asher. Constructive Spiking Neural Networks for Simulations of Neuroplasticity. PhD thesis, The University of Adelaide, 2018.
```

## Reuse and copyright

No open-source license has been applied to this repository at this time. Unless a license is added later, the default copyright position applies: the thesis text, figures, and source remain copyrighted by their respective rights holders.

The source is public for archival, educational, and citation purposes. Please ask before reusing substantial text or figures beyond normal citation/fair-dealing/fair-use contexts.

## Notes for future maintenance

- The repository is an archival final-version import, not an actively maintained LaTeX template.
- Old scratch/draft files from the working directory have been removed from the public source import.
- The handwritten signature image was removed from the public source; the declaration now uses a typed name.
