NAME  = example
SHELL = bash

SRC   = example
BUILD = build

export TEXINPUTS := $(SRC):$(TEXINPUTS)
export BIBINPUTS := $(SRC):$(BIBINPUTS)

V ?= 0
ifeq ($(V),1)
    LATEX_MODE := nonstopmode
    LATEXMK_FLAGS :=
else
    LATEX_MODE := batchmode
    LATEXMK_FLAGS := -silent
endif

.PHONY: all clean distclean

all: $(BUILD)/$(NAME).pdf

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/$(NAME).pdf: $(SRC)/$(NAME).tex .latexmkrc | $(BUILD)
	latexmk -pdf -shell-escape -recorder \
		-interaction=$(LATEX_MODE) \
		-outdir=$(BUILD) \
		$(LATEXMK_FLAGS) $<

clean:
	rm -f $(BUILD)/$(NAME).{aux,fls,glo,gls,hd,idx,ilg,ind,ins,log,out}

distclean: clean
	rm -f $(BUILD)/$(NAME).{pdf,sty}

buildclean:
	rm -rf $(BUILD)
