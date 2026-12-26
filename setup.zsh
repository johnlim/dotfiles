#!/usr/bin/env zsh
git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim
ln -s ~/git/dotfiles/.vimrc ~/.vimrc
vim +PluginInstall +qall

ln -s ~/git/dotfiles/.vimrc ~/.ideavimrc

ln -s ~/git/dotfiles/.inputrc ~/.inputrc

# Keep ~/.zshrc as a local file that loads the shared one, so that tools which
# add lines to ~/.zshrc (such as Aikido) don't change this repo
grep -qs 'git/dotfiles/.zshrc' ~/.zshrc || echo 'source ~/git/dotfiles/.zshrc' >> ~/.zshrc
