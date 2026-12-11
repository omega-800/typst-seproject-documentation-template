# Make configuration to build PDFs from Typst sources and Diffs of these.
# (c) Georgiy Shevoroshkin 2026

# Tested with the typst snapshot in flake.nix

gitDescription:
	git describe --exclude "typstdiff-base" --always --long --dirty --broken > gitDescription.tmp

out:
	mkdir -p out

doc: out gitDescription
	typst compile --root . src/main.typ out/main.pdf

proposal: out gitDescription
	typst compile --root . src/project-proposal-standalone.typ out/project-proposal-standalone.pdf

gitDiffDescription:
	# Note the double $ are needed to escape the $ within a makefile.
	# Use only one $ when running the following command in the shell.
	printf "%s (diff with %s)" $$(git describe --exclude "typstdiff-base" --always --long --dirty --broken) $$(git describe  --exclude "typstdiff-base" --always --long typstdiff-base) > gitDescription.tmp

doc_diff: gitDiffDescription
	rm -rf typstdiff-base
	mkdir typstdiff-base
	git archive --format=tar typstdiff-base | (cd typstdiff-base && tar xf -)
	# Note: Change to the base directory before running latexdiff. Otherwise the .sty files cannot be found.
	# Note: In the makefile, each command is executed in a sub-process shell. Therefore, one needs to chain `cd` using `&&` or `;` into one command.
	# Note: The `-` prefix instructs make to ignore the exit code of the command. The exit code of the following command is ignored since latexdiff and pdflatex do not work well together. Pdflatex generates an error, but is still able to generate the document. 
	-cd typstdiff-base/src && \
		latexdiff -V --flatten main.tex  ../../src/main.tex > diff.tex && \
		latexmk -outdir=../../out -cd -interaction=batchmode -pdf -f diff.tex

all: proposal doc doc_diff

clean:
	rm -rf out
	rm -rf typstdiff-base
	rm gitDescription.tmp

# Can be used locally as e.g. make docker-doc or make docker-proposal, ... 
docker-%:
	docker run --rm -v "$(CURDIR)/../:/opt/ws" -w "/opt/ws/Documentation" registry.gitlab.com/islandoftex/images/texlive:latest make $*
