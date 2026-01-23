# setup tab completion for commands
# compinit is called in setup-deps.zsh to avoid duplication
# use colors
autoload -U colors && colors
# use builtin promts
autoload -U promptinit && promptinit
prompt pws
# use hooks
autoload -U add-zsh-hook
# use interactive promt
setopt prompt_subst

setopt completealiases

# why would you type 'cd dir' if you could just type 'dir'?
setopt AUTO_CD

source "$(dirname $0)/setup-deps.zsh"

# autoload all autoloadable files: history, aliases, etc
for conf ($(dirname $0)/autoload/*.zsh); do
  source $conf
done

PATH="/opt/homebrew/bin:${PATH}"

# zoxide is a smarter cd command, inspired by z and autojump.
eval "$(zoxide init zsh)"

# bind zsh configs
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
