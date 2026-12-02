.PHONY: build publish quick
include .env
build: 		mkdocs.yml docs/
	$(ZENSICAL) build
	cp -rf site/* $(TARGET_DIR)
