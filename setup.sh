#!/bin/zsh

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
ln -s `pwd`/tmux.conf ~/.tmux.conf
ln -s `pwd`/init.vim ~/.config/nvim/init.vim
