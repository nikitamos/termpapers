TYPST = typst

SOURCES = main.typ \
          graphics/00_list_of_docs.typ \
          graphics/01_functional.typ \
          graphics/02_block.typ \
          graphics/04_sequence.typ

OBJECTS = $(SOURCES:.typ=.pdf)

.PHONY: all watch clean
all: $(OBJECTS)

$(OBJECTS): %.pdf: %.typ
	$(TYPST) compile $< $@ --root .

watch:
	$(TYPST) watch main.typ

clean:
	rm -f $(OBJECTS)
