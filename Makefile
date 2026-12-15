# Licensed under the MIT License
# https://github.com/craigahobbs/markdown-up-py/blob/main/LICENSE


# Download python-build
PYTHON_BUILD_DIR ?= ../python-build
define WGET
ifeq '$$(wildcard $(notdir $(1)))' ''
$$(info Downloading $(notdir $(1)))
$$(shell [ -f $(PYTHON_BUILD_DIR)/$(notdir $(1)) ] && cp $(PYTHON_BUILD_DIR)/$(notdir $(1)) . || $(call WGET_CMD, $(1)))
endif
endef
WGET_CMD = if command -v wget >/dev/null 2>&1; then wget -q -c $(1); else curl -f -Os $(1); fi
$(eval $(call WGET, https://craigahobbs.github.io/python-build/Makefile.base))
$(eval $(call WGET, https://craigahobbs.github.io/python-build/pylintrc))


# Specify the documentation directory
GHPAGES_SRC := build/doc/


# Install bare-script for the BareScript unit tests
TESTS_REQUIRE := bare-script


# Include python-build
include Makefile.base


# The maintainer's own packages are exempt from the minimum release age
RELEASE_AGE_EXCLUDE := bare-script chisel schema-markdown


# Disable pylint docstring warnings
PYLINT_ARGS := $(PYLINT_ARGS) --disable=missing-class-docstring --disable=missing-function-docstring --disable=missing-module-docstring


help:
	@echo "            [test-app]"


clean:
	rm -rf Makefile.base pylintrc


doc: $(DEFAULT_VENV_BUILD)
	mkdir -p build/doc
	cp -R static/* build/doc
	cp README.md build/doc


.PHONY: test-app
commit: test-app
test-app: $(DEFAULT_VENV_BUILD)
	$(DEFAULT_VENV_BIN)/bare -x -m src/markdown_up/static/*.bare src/markdown_up/static/test/test*.bare
	$(DEFAULT_VENV_BIN)/bare -s -m src/markdown_up/static/test/runTests.bare
	$(DEFAULT_VENV_BIN)/bare -d -m src/markdown_up/static/test/runTests.bare$(if $(TEST), -v vUnittestTest "'$(TEST)'")


.PHONY: run
run: $(DEFAULT_VENV_BUILD)
	$(DEFAULT_VENV_BIN)/markdown-up$(if $(ARGS), $(ARGS))
