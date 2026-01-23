# Purpose: File and directory navigation aliases and settings
# Contains: ls variants, file operations, directory navigation shortcuts

# === FILE LISTING ===

# List directory contents with eza (modern ls replacement)
alias ls='echo \>\> $fg_no_bold[green]$(pwd)$reset_color; eza --color=auto'
alias l='eza'
alias ll='eza -l'
alias la='eza -la'
alias lsa='eza -lah'
alias sl='ls'  # typo correction

alias p='pwd'
alias o='open'

# === DIRECTORY NAVIGATION ===

# Directory navigation options
setopt auto_name_dirs
setopt auto_pushd           # Push changed dir to directory stack
setopt pushd_ignore_dups    # Don't push duplicates

# Quick parent directory navigation
alias ..='cd ..'
alias ...='cd ../..'

# Navigate directory stack (use with 'dirs -v' to see stack)
alias 1='cd -'
alias 2='cd +2'
alias 3='cd +3'
alias 4='cd +4'
alias 5='cd +5'
alias 6='cd +6'
alias 7='cd +7'
alias 8='cd +8'
alias 9='cd +9'

# Show directory stack
alias d='dirs -v | head -10'
