#!/bin/zsh

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
ln -s `pwd`/tmux.conf ~/.tmux.conf
NVIM_CONFIG=${XDG_DATA_HOME:-$HOME/.local/share}/nvim
mkdir -p $NVIM_CONFIG
ln -s `pwd`/init.vim $NVIM_CONFIG
sh -c 'curl -fLo "${NVIM_CONFIG}/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
mkdir -p "$HOME/.bin"
for zfile in $(ls z*); rm ~/.$zfile && ln -s `pwd`/$zfile ~/.$zfile;

# Install portable global git hooks (e.g. ctx-builder main-branch refresh)
GIT_HOOKS_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/git/hooks"
mkdir -p "$(dirname "$GIT_HOOKS_DIR")"
rm -rf "$GIT_HOOKS_DIR"
ln -sfn "$(pwd)/git/hooks" "$GIT_HOOKS_DIR"
git config --global core.hooksPath "$GIT_HOOKS_DIR"
