.PHONY: serve zip

serve:
	@hugo server --port 8888 --buildDrafts --disableFastRender --noHTTPCache

zip:
	@mkdir -p build
	@rm -f build/manuscript.zip
	@zip -qr build/manuscript.zip content hugo.toml README.md REFINEMENT.md Makefile -x '*/.DS_Store'
