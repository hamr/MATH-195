.PHONY: help
help: ## Display available commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

01/homework.pdf: 01/homework.tex  ## homework for module 1
	# pdflatex $< --output-directory=$(dir $@) --halt-on-error
	cd $(dir $@) && pdflatex $(notdir $<) -halt-on-error
