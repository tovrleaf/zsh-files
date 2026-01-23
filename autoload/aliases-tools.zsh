# Purpose: Tool shortcuts and utility functions
# Contains: Common tool aliases, security functions, brew utilities

# === BASIC TOOL SHORTCUTS ===

alias g='git'
alias v='nvim'
alias u='uname -a'
alias d='diff-so-fancy'
alias cat='ccat'            # Colorized cat
alias week='date +%V'       # Show week number

# === THEFUCK INTEGRATION ===
# Corrects previous command mistakes - type 'fuck' after an error
eval $(thefuck --alias)

# === SECURITY FUNCTIONS ===

# Generate secure random password (64-74 characters with symbols)
alias genpassword='pwgen -y -s $(( ( RANDOM % 10 ) + 64 )) -1'

# Generate SSH key pair
# Usage: skeygen email@address user@service
function _sshkeygenwrapper() {
    if [ "$#" -ne "2" ]; then
        echo "Usage: email@address user@service"
        return
    fi

    f="$HOME/.ssh/${2}_id_rsa"

    ssh-keygen -t rsa -b 4096 -C "${1}" -f "${f}"
    echo "To add SSH private key to the ssh-agent and store passphrase in the keychain, run"
    echo -e "\tssh-add -K $f"
}
alias skeygen='_sshkeygenwrapper $@'

# Calculate SHA256 hash of a file
function _sha256sum() {
    openssl sha256 $1 | cut -d' ' -f2
}
alias sha256sum='_sha256sum $@'

# === BREW UTILITIES ===

# Dump current brew packages to Brewfile with diff preview
function _brewdump() {
    future="$(brew bundle dump --file=-)"
    diff -u ~/.config/Brewfile <(echo "${future}") | diff-so-fancy

    if read -q "choice?Do you want to continue? (y/n): "; then
        echo "Continuing..."
    else
        return
    fi
    brew bundle dump --force --file=~/.config/Brewfile
}
alias brewdump='_brewdump'
