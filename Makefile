CFLAGS = -g -O2 -Wall -Wextra
LDFLAGS =
LDLIBS = -lX11 -lXext -lXrender -lXrandr

prefix = /usr/local
bindir = $(prefix)/bin
biname = xdeskwrap

CC = cc
RM = rm -f
INSTALL = install

all: $(biname)

install: $(biname)
	$(INSTALL) -d -m 755 '$(DESTDIR)$(bindir)'
	$(INSTALL) $(biname) '$(DESTDIR)$(bindir)'

clean:
	$(RM) $(biname)

uninstall:
	$(RM) '$(DESTDIR)$(bindir)/$(biname)'

.PHONY: all install uninstall clean