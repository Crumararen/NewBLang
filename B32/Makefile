# B32 v0.7 - main.c includes the compiler implementation.
CC ?= cc
CFLAGS ?= -O2 -std=c89 -Wall -Wextra -m32
EXEEXT ?=
PROGRAM = b32$(EXEEXT)
HEADERS = lexer.h macro.h include.h proto.h lib.h chead.h bridge.h expr.h x86.h parser.h

.PHONY: all clean
all: $(PROGRAM)

$(PROGRAM): main.c $(HEADERS)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ main.c $(LDLIBS)

clean:
	$(RM) $(PROGRAM)
