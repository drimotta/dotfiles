#!/bin/zsh

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

brew install neovim
brew install tmux
brew install fzf
brew install the_silver_searcher

sudo ./warsaw-setup

./setup.sh
