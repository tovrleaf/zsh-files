# Purpose: Main zsh configuration entry point
# Contains: Shell options, plugin initialization, tool integrations (zoxide, fzf)

# === SHELL OPTIONS ===

# compinit is called in setup-deps.zsh to avoid duplication
# use colors
autoload -U colors && colors
autoload -U promptinit && promptinit
prompt pws
autoload -U add-zsh-hook
setopt prompt_subst         # Enable prompt substitution for dynamic prompts
setopt completealiases      # Complete aliases
setopt AUTO_CD              # Type directory name to cd into it

# === PLUGIN LOADING ===

source "$(dirname $0)/setup-deps.zsh"

# Load all configuration modules from autoload/
for conf ($(dirname $0)/autoload/*.zsh); do
  source $conf
done

# === PATH CONFIGURATION ===

PATH="/opt/homebrew/bin:${PATH}"

# === TOOL INTEGRATIONS ===

EDITOR=nvim

# Claude Code: keep its config under ~/.config instead of ~/.claude
export CLAUDE_CONFIG_DIR="$HOME/.config/claude"

# zoxide: smarter cd command (tracks frequently used directories)
eval "$(zoxide init zsh)"

# fzf: fuzzy finder integration
source <(fzf --zsh)
export FZF_DEFAULT_OPTS=$FZF_DEFAULT_OPTS'
  --color=fg:#d0d0d0,fg+:#d0d0d0,bg:-1,bg+:#262626
  --color=hl:#5f87af,hl+:#5fd7ff,info:#afaf87,marker:#87ff00
  --color=prompt:#d7005f,spinner:#af5fff,pointer:#af5fff,header:#87afaf
  --color=border:#262626,preview-border:#426a72,label:#aeaeae,query:#d9d9d9
  --border="rounded" --border-label="" --preview-window="border-rounded" --margin="01"
  --prompt="> " --marker=">" --pointer="◆" --separator="─"
  --style full
  --preview "fzf-preview.sh {}" --bind "focus:transform-header:file --brief {}"'
