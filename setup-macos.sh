#!/bin/zsh

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

brew install git\
  1password-cli\
  neovim\
  tmux\
  fzf\
  the_silver_searcher\
  glow\
  bat\
  go\
  rustup\
  rbenv\
  nvm

sudo ./warsaw-setup

./setup.sh
