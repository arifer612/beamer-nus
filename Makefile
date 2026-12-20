NAME  = example
SHELL = bash

SRC   = src
BUILD = build

export TEXINPUTS := $(SRC):$(TEXINPUTS)

V ?= 0
ifeq ($(V),1)
    LATEX_MODE := nonstopmode
    LATEX_OUTPUT :=
else
    LATEX_MODE := batchmode
    LATEX_OUTPUT := > /dev/null
endif

.PHONY: all clean distclean

all: $(BUILD)/$(NAME).pdf

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/$(NAME).pdf: $(SRC)/$(NAME).tex | $(BUILD)
	pdflatex -shell-escape -recorder -interaction=$(LATEX_MODE) -output-directory=$(BUILD) $< $(LATEX_OUTPUT)
	if [ -f $(BUILD)/$(NAME).glo ]; then makeindex -q -s gglo.ist -o $(BUILD)/$(NAME).gls $(BUILD)/$(NAME).glo; fi
	if [ -f $(BUILD)/$(NAME).idx ]; then makeindex -q -s gind.ist -o $(BUILD)/$(NAME).ind $(BUILD)/$(NAME).idx; fi
	pdflatex -recorder -interaction=nonstopmode -output-directory=$(BUILD) $< > /dev/null
	pdflatex -recorder -interaction=nonstopmode -output-directory=$(BUILD) $< > /dev/null

clean:
	rm -f $(BUILD)/$(NAME).{aux,fls,glo,gls,hd,idx,ilg,ind,ins,log,out}

distclean: clean
	rm -f $(BUILD)/$(NAME).{pdf,sty}

buildclean:
	rm -rf $(BUILD)
