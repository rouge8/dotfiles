BIN = ~/.local/bin
FISH_COMPLETIONS_DIR = ~/.config/fish/completions

.PHONY: all clean

all: Brewfile

Brewfile: $(shell brew --prefix)/Cellar/* $(shell brew --prefix)/Caskroom/*
	brew bundle dump --force --no-restart --no-cargo --no-uv --no-npm --no-vscode
