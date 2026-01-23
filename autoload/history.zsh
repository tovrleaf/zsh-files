# Purpose: Zsh history configuration
# Contains: History size, deduplication, and behavior settings

# === HISTORY SIZE ===

# Remember a years worth of history
SAVEHIST=10000
HISTSIZE=10000

# === HISTORY BEHAVIOR ===

# Don't overwrite but append
setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY   # Write after each command
#setopt SHARE_HISTORY       # Share history between multiple shells (disabled)

# === HISTORY DEDUPLICATION ===

# If I type cd and then cd again, only save the last one
setopt HIST_IGNORE_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_IGNORE_ALL_DUPS  # Even if there are commands in between, only save the last one
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS
setopt HIST_REDUCE_BLANKS

# === HISTORY FILTERING ===

# If a line starts with a space, don't save it.
setopt HIST_IGNORE_SPACE
setopt HIST_NO_STORE
setopt HIST_VERIFY           # Show the change before executing when using history expansion

# === HISTORY METADATA ===

# Save the time and how long a command ran
setopt EXTENDED_HISTORY
