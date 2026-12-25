.NOTPARALLEL:

# ======================================== #
# Variables                                #
# ======================================== #

SCRIPTS := $(CURDIR)/scripts

XDG_CONFIG_HOME ?= $(HOME)/.config
XDG_DATA_HOME   ?= $(HOME)/.local/share

THEMES  := $(XDG_DATA_HOME)/themes
HYPR    := $(XDG_CONFIG_HOME)/hypr
GHOSTTY := $(XDG_CONFIG_HOME)/ghostty

# ======================================== #
# Help                                     #
# ======================================== #

.PHONY: help
help:
	@echo "Usage:"
	@echo "  make all              Install CLI + desktop configs"
	@echo "  make update           Update system packages"
	@echo "  make cli              Install CLI config"
	@echo "  make desktop          Install desktop config"
	@echo "  make TARGET           Create a symlink (e.g. make $(HYPR))"

# ======================================== #
# All                                      #
# ======================================== #

.PHONY: all
all: cli desktop

.PHONY: update
update:
	sudo pacman -Syu

# ======================================== #
# CLI                                      #
# ======================================== #

.PHONY: install-cli
install-cli: update
	"$(SCRIPTS)/install-cli.sh"

.PHONY: cli
cli: install-cli

# ======================================== #
# Desktop                                  #
# ======================================== #

.PHONY: install-desktop
install-desktop: update
	"$(SCRIPTS)/install-desktop.sh"

.PHONY: desktop
desktop: install-desktop $(THEMES) $(HYPR) $(GHOSTTY)

# ======================================== #
# Symlinks                                 #
# ======================================== #

$(XDG_CONFIG_HOME)/%: $(CURDIR)/.config/% FORCE
	"$(SCRIPTS)/link.sh" "$<" "$@"

$(XDG_DATA_HOME)/%: $(CURDIR)/.local/share/% FORCE
	"$(SCRIPTS)/link.sh" "$<" "$@"

$(HOME)/%: $(CURDIR)/% FORCE
	"$(SCRIPTS)/link.sh" "$<" "$@"

.PHONY: FORCE
