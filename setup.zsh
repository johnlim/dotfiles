#!/usr/bin/env zsh

# Vim & Vundle
GITHUB_BASE="https://github.com"
VUNDLE_REPO="VundleVim/Vundle.vim.git"
if [[ ! -d ~/.vim/bundle/Vundle.vim ]]; then
  git clone "${GITHUB_BASE}/${VUNDLE_REPO}" ~/.vim/bundle/Vundle.vim
fi
ln -sf ~/git/dotfiles/.vimrc ~/.vimrc
vim +PluginInstall +qall

# IdeaVim & Readline
ln -sf ~/git/dotfiles/.vimrc ~/.ideavimrc
ln -sf ~/git/dotfiles/.inputrc ~/.inputrc

# VS Code (enable key-repeat for Vim navigation and symlink settings.json)
defaults write com.microsoft.VSCode ApplePressAndHoldEnabled -bool false
mkdir -p ~/Library/Application\ Support/Code/User
ln -sf ~/git/dotfiles/vscode/settings.json ~/Library/Application\ Support/Code/User/settings.json

# Keep ~/.zshrc as a local file that loads the shared one, so that tools which
# add lines to ~/.zshrc (such as Aikido) don't change this repo
grep -qs 'git/dotfiles/.zshrc' ~/.zshrc || echo 'source ~/git/dotfiles/.zshrc' >> ~/.zshrc

