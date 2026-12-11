# Make configuration to build PDFs from Typst sources and Diffs of these.
# (c) Georgiy Shevoroshkin 2026

# Tested with the typst snapshot in flake.nix

gitDescription:
	git describe --exclude "typstdiff-base" --always --long --dirty --broken > src/gitDescription.tmp

out:
	mkdir -p out

doc: out gitDescription
	typst compile --root . src/main.typ out/main.pdf

proposal: out gitDescription
	typst compile --root . src/project-proposal-standalone.typ out/project-proposal-standalone.pdf

gitDiffDescription:
	# Note the double $ are needed to escape the $ within a makefile.
	# Use only one $ when running the following command in the shell.
	printf "%s (diff with %s)" $$(git describe --exclude "typstdiff-base" --always --long --dirty --broken) $$(git describe  --exclude "typstdiff-base" --always --long typstdiff-base) > src/gitDescription.tmp

doc_diff: gitDiffDescription
	rm -rf typstdiff-base
	mkdir typstdiff-base
	git archive --format=tar typstdiff-base | (cd typstdiff-base && tar xf -)
	typst-diff src/main.typ typstdiff-base/src/main.typ -o out/diff.pdf

all: proposal doc doc_diff

clean:
	rm -rf out
	rm -rf typstdiff-base
	rm src/gitDescription.tmp

# Can be used locally as e.g. make docker-doc or make docker-proposal, ... 
docker-%:
	docker run --rm -v "$(CURDIR)/../:/opt/ws" -w "/opt/ws/Documentation" registry.gitlab.com/islandoftex/images/texlive:latest make $*
