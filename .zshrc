# Vi mode at the prompt, with jj as Escape
bindkey -v
bindkey -M viins 'jj' vi-cmd-mode

# Tab completion, including tools installed by Homebrew
if [[ -n "$HOMEBREW_PREFIX" ]]; then
  FPATH="$HOMEBREW_PREFIX/share/zsh/site-functions:$FPATH"
fi
autoload -Uz compinit && compinit
