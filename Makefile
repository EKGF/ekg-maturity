GRAPHARCH ?= grapharch
PYTHON ?= python3
OUTPUT_ROOT ?= output/grapharch
PREVIEW_PORT ?= 8000

.PHONY: all docs-build docs-serve
all: docs-build

docs-build:
	$(GRAPHARCH) publication build-site --strict=warning \
		--source . --definitions .grapharch/project.ttl \
		--project urn:ekg-maturity --target urn:ekg-maturity:website \
		--output-root "$(OUTPUT_ROOT)"

docs-serve: docs-build
	$(PYTHON) -m http.server --directory "$(OUTPUT_ROOT)/maturity" "$(PREVIEW_PORT)"
