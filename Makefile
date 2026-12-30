LIBDIR ?= lib
include $(LIBDIR)/main.mk

$(LIBDIR)/main.mk:
ifdef ID_TEMPLATE_HOME
	ln -s "$(ID_TEMPLATE_HOME)" "$(LIBDIR)"
else
	git clone --depth 10 --branch main https://github.com/martinthomson/i-d-template "$(LIBDIR)"
endif
