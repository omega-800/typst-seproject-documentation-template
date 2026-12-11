The aim of this repository is to provide an easy to use typst template for
documenting software projects.

This is a rewrite of <https://gitlab.ost.ch/SEProj/latex-documentation-template>
(C) Farhad Mehta.

# Usage

Fork this repository before working on a concrete project documentation.

This repository is configured to be usable within VS Code, using the typst
plugin.

Alternatively, you may use your favourite typst editor.

The included makefile can be used via the `make doc` command within the
`Documentation` directory to build the pdf version of the documentation. The
`make doc_diff` command can be used to generate the diff pdf via typst-diff.
Make sure that you tag the base version you want to use for the diff with the
`typstdiff-base` tag in the repository. Take a look at `Documentation/makefile`
for more information.

The repository has also been configured to automatically build
`Documentaton/out/main.pdf` and `Documentation/out/diff.pdf` upon every push
onto gitlab. These can be found within `CI/CD -> Jobs -> Artifacts`. Take a
look at `.gitlab-ci.yml` for more information.

You may use the `Documentation/releases` directory to store and commit
individual versions of your documentation and diffs for convenience.

Note: The template is tested and designed to be compatible with the typst
snapshot specified in `gitlab-ci.yml`. In case you experience problems building
articles from the template locally, please make sure that you are using the
same snapshot.
