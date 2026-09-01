PROJECT_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))

.PHONY: help
help: ## Display available commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

# Use phony target 'hooks' to run scripts/make-gitHeadInfo.gin every time.
.git/gitHeadInfo.gin: hooks

hooks:
	$(PROJECT_DIR)/scripts/make-gitHeadInfo.gin

01/homework.pdf: 01/homework.tex .git/gitHeadInfo.gin ## homework for module 1
	cd $(dir $@) && pdflatex $(notdir $<) -halt-on-error
