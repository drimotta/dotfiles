#!/bin/zsh

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
ln -s `pwd`/tmux.conf ~/.tmux.conf
NVIM_CONFIG=${XDG_DATA_HOME:-$HOME/.local/share}/nvim
mkdir -p $NVIM_CONFIG
ln -s `pwd`/init.vim $NVIM_CONFIG
sh -c 'curl -fLo "${NVIM_CONFIG}/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
mkdir $HOME/.bin
for zfile in $(ls z*); rm ~/.$zfile && ln -s `pwd`/$zfile ~/.$zfile;
