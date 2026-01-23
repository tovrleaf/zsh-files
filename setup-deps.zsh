# Purpose: Load zsh plugins and dependencies from homebrew
# Contains: Syntax highlighting, autosuggestions, history search, powerlevel10k theme

#/!usr/bin/env zsh

# Error helper function
function err () {
  echo "${@} does not exists"
  echo "Please run $(dirname $0)/setup-init.zsh to install dependencies" >&2
}

# Performance: Cache brew --prefix to avoid 5 expensive subprocess calls
if type brew &>/dev/null; then
  brew_prefix="$(brew --prefix)"
  FPATH=$brew_prefix/share/zsh-completions:$FPATH

  autoload -Uz compinit
  compinit

  # Syntax highlighting (must be loaded before history-substring-search)
  f="$brew_prefix/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
  test -f "$f" || err "${f}"
  test -f "$f" && source "${f}"

  # History substring search (up/down arrows search history)
  f="$brew_prefix/share/zsh-history-substring-search/zsh-history-substring-search.zsh"
  test -f "$f" || err "${f}"
  test -f "$f" && source "${f}"

  # Autosuggestions (suggests commands as you type)
  f="$brew_prefix/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  test -f "${f}" || err "${f}"
  test -f "${f}" && source "${f}"
  
  # Powerlevel10k theme
  f="$brew_prefix/share/powerlevel10k/powerlevel10k.zsh-theme"
  test -f "${f}" || err "${f}"
  test -f "${f}" && source "${f}"
fi

# === USER PLUGINS ===

# scm breeze - sourced in .zshrc for user control, commented to avoid duplication
# f="$HOME/.config/zsh/deps/scm_breeze/scm_breeze.plugin.zsh"
# test -f "${f}" || err "${f}"
# test -f "${f}" && source "${f}"

unfunction err
