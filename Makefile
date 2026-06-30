SRCDIR = src
INCDIR = include
BUILDIR = build
OBJDIR = $(BUILDIR)/obj
OUTDIR = $(BUILDIR)/out

SOURCES = $(wildcard $(SRCDIR)/*.c)
OBJECTS = $(patsubst $(SRCDIR)/%, $(OBJDIR)/%,$(SOURCES:.c=.o))
HEADERS = $(wildcard ${INCDIR}*.h)
OUTPUT = $(OUTDIR)/run

CC = cc
CCFLAGS = -I ./$(INCDIR)

.PHONY: all init

all: init $(OUTPUT)

init:
	@mkdir -p $(OBJDIR) $(OUTDIR)

$(OBJDIR)/%.o: $(SRCDIR)/%.c
	$(CC) $(CCFLAGS) -c $< -o $@

$(OUTPUT): $(OBJECTS)
	$(CC) -o $@ $^
		
		

