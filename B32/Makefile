# To build just the compiler itself, run "make b32".
# To package, "make package" or just "make".
# To clean, "make clean", as usual.
CC ?= cc
CFLAGS ?= -O2 -std=c89 -Wall -Wextra -m32
EXEEXT ?=
PROGRAM = b32$(EXEEXT)
HEADERS = lexer.h macro.h include.h proto.h lib.h chead.h bridge.h expr.h x86.h parser.h
VERSION ?= 0~local
MAINTAINER ?= Crumararen
DOCS = $(wildcard README LICENSE)
MANPAGE = $(firstword $(wildcard b32.1 b32.1.gz))

.PHONY: all package clean
all: $(PROGRAM)
ifeq ($(EXEEXT),)
all: package
endif

$(PROGRAM): main.c $(HEADERS)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ main.c $(LDLIBS)

package: $(PROGRAM) $(DOCS) $(MANPAGE)
	@set -eu; \
	case "$$(LC_ALL=C readelf -h "$(PROGRAM)")" in \
	  *ELF32*"Intel 80386"*) arch=i386 ;; \
	  *ELF64*"X86-64"*) arch=amd64 ;; \
	  *) echo "Expected an i386 or amd64 Linux executable" >&2; exit 1 ;; \
	esac; \
	tmp=$$(mktemp -d ./.b32-deb.XXXXXX); \
	trap 'rm -rf "$$tmp"' EXIT; \
	root="$$tmp/root"; doc="$$root/usr/share/doc/b32"; \
	install -d -m 755 "$$root/DEBIAN" "$$doc"; \
	install -Dm755 "$(PROGRAM)" "$$root/usr/bin/b32"; \
	for f in $(DOCS); do install -m644 "$$f" "$$doc/"; done; \
	if [ -n "$(MANPAGE)" ]; then \
	  man="$$root/usr/share/man/man1"; install -d "$$man"; \
	  case "$(MANPAGE)" in \
	    *.gz) install -m644 "$(MANPAGE)" "$$man/b32.1.gz" ;; \
	    *) gzip -9nc "$(MANPAGE)" > "$$man/b32.1.gz" ;; \
	  esac; \
	fi; \
	printf '%s\n' 'Package: b32' 'Version: $(VERSION)' "Architecture: $$arch" \
	  'Maintainer: $(MAINTAINER)' 'Section: devel' 'Priority: optional' \
	  'Depends: libc6' 'Recommends: nasm' \
	  'Description: B32 compiler for 32-bit x86 NASM assembly' > "$$root/DEBIAN/control"; \
	deb="b32_$(VERSION)_$$arch.deb"; \
	dpkg-deb --root-owner-group --build "$$root" "$$tmp/$$deb"; \
	mv -f "$$tmp/$$deb" "$$deb"; echo "Created $$deb"

clean:
	$(RM) $(PROGRAM) b32_$(VERSION)_i386.deb b32_$(VERSION)_amd64.deb
