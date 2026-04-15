export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME=""

plugins=(git)
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
source "$ZSH/oh-my-zsh.sh"
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

eval "$(starship init zsh)"
