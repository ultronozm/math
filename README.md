# math

Personal TeX and Org notes published at <https://ultronozm.github.io/math/>.

The site is built by [tex-site](https://github.com/ultronozm/tex-site), a
GitHub Action pinned in `.github/workflows/site.yml`.  This repository holds
only the notes and the site's choices: `*.tex`, `*.org`, `common.tex`,
`refs.bib`, `images/`, `config.json`, `index.org` and `scripts/`.  To upgrade
the engine, change the version in the workflow.

To preview locally, with a checkout of tex-site at the same version:

```sh
../tex-site/bin/tex-site preview --port 8000   # the site, in _site/
../tex-site/bin/tex-site convert note.tex      # one note, in place
```

## Readers

A note with `\begin{sketch}` can also be built as a reader, a page where
sketches stand beside the arguments they summarize and fold them.  Set
`SKETCHES_PYTHON` to the python of an environment with `sketches_html`
installed (see the sketches repository); after each conversion,
`scripts/sketches-reader.sh` (config.json `build.afterConvert`) writes the
reader to `note-reader/`.  Without the variable it does nothing, and CI does
not build readers.

## Deployment

The live site is served from the generated `deploy` branch, a snapshot that
each run recreates from `main` plus the built PDFs, HTML, aux files and the
index.  See tex-site's [build documentation](https://github.com/ultronozm/tex-site/blob/main/docs/building.md).
