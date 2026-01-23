# Purpose: Shell configuration shortcuts and global pipe aliases
# Contains: zsh config editing shortcuts, global aliases for piping

# === SHELL CONFIG SHORTCUTS ===

alias sz='source ~/.zshrc'
alias ez='vim ~/.zshrc'
alias cdz='cd ~/.config/zsh'

# === GLOBAL PIPE ALIASES ===
# Global aliases (-g) can be used anywhere in a command, not just at the start
# Example: ls G pattern  →  ls | grep pattern
# Example: cat file C    →  cat file | wc -l

alias -g C='|wc -l'         # Count lines
alias -g G='|grep'          # Grep filter
alias -g L='|less'          # Page through output
alias -g CP='|pbcopy'       # Copy to clipboard
alias -g J='|jq'            # JSON processing
alias -g D='|diff-so-fancy' # Pretty diff
