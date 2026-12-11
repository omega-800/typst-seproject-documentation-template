# Make configuration to build PDFs from Typst sources and Diffs of these.
# (c) Georgiy Shevoroshkin 2026

# Tested with the typst snapshot in flake.nix

.PHONY: gitDescription develop doc proposal doc_diff all clean 

gitDescription:
	git describe --exclude "typstdiff-base" --always --long --dirty --broken > src/gitDescription.tmp

out:
	mkdir -p out

develop: out gitDescription
	trap 'kill 0' SIGINT; zathura out/main.pdf & typst watch --root . src/main.typ out/main.pdf

doc: out gitDescription
	typst compile --root . src/main.typ out/main.pdf

proposal: out gitDescription
	typst compile --root . src/project-proposal-standalone.typ out/project-proposal-standalone.pdf

doc_diff: 
	rm -rf typstdiff-base
	mkdir typstdiff-base
	git archive --format=tar typstdiff-base | (cd typstdiff-base && tar xf -)
	printf "%s (diff with %s)" $$(git describe --exclude "typstdiff-base" --always --long --dirty --broken) $$(git describe  --exclude "typstdiff-base" --always --long typstdiff-base) | tee src/gitDescription.tmp > typstdiff-base/src/gitDescription.tmp
	typst-diff src/main.typ typstdiff-base/src/main.typ -o out/diff.pdf

all: proposal doc doc_diff

clean:
	rm -rf out
	rm -rf typstdiff-base
	rm src/gitDescription.tmp
