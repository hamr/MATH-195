PROJECT_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
SRCS := 01/01-homework.tex \
	02/02-homework.tex \
	03/03-homework.tex \
	04/04-homework.tex \
	05/4.4-homework.tex \
	05/4.5-homework.tex \
	05/4.6-homework.tex \
	06/4.7-homework.tex \
	06/4.8-homework.tex \
	07/4.10-homework.tex \
	07/5.1-homework.tex \
	07/5.2-homework.tex \
	07/5.3-homework.tex \
	08/8.2-homework.tex \
	08/8.5-homework.tex
TARGETS := $(patsubst %.tex, %.pdf, $(SRCS))
INCLUDES := .git/gitHeadInfo.gin include/preamble.tex

.PHONY: help
help: ## Display available commands
	@grep -E '^[^:^\t^#]+:.*? ## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'
	@echo "TARGETS"
	@printf "%s\n" $(TARGETS)

.PHONY: all
all: $(TARGETS)  ## Make all targets

# OBJ = $(patsubst src/%.c, obj/%.o, $(SRC))
.PHONY: clean
clean:  ## Remove generated files
	@echo rm -v $(TARGETS) $(patsubst %.tex, %.aux, $(SRCS)) $(patsubst %.tex, %.log, $(SRCS))

# Use phony target 'hooks' to run scripts/make-gitHeadInfo.gin every time.
.PHONY: hooks
.git/gitHeadInfo.gin: hooks  ## cache git info for latex

hooks:
	$(PROJECT_DIR)/scripts/make-gitHeadInfo.gin

01/01-homework.pdf: 01/01-homework.tex .git/gitHeadInfo.gin ## Module 1 homework
	cd $(dir $@) && pdflatex $(notdir $<) -halt-on-error

02/02-homework.pdf: 02/02-homework.tex 02/02-homework-2.3.tex 02/02-homework-2.4.tex 02/02-homework-2.5.tex $(INCUDES) ## Module 2 homework
	cd $(dir $@) && pdflatex $(notdir $<) -halt-on-error

03/03-homework.pdf: 03/03-homework.tex 03/03-homework-3.1.tex 03/03-homework-3.2.tex 03/03-homework-3.3.tex $(INCLUDES) ## Module 3 homework
	cd $(dir $@) && pdflatex $(notdir $<) -halt-on-error

04/04-homework.pdf: 04/04-homework.tex 04/04-homework-3.4.tex 04/04-homework-4.1.tex 04/04-homework-4.2.tex 04/04-homework-4.3.tex $(INCLUDES) ## Module 4 homework
	cd $(dir $@) && pdflatex $(notdir $<) -halt-on-error

%.pdf: %.tex $(INCLUDES)
	cd $(dir $@) && pdflatex -halt-on-error $(notdir $<)
