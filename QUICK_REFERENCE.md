# Quick Reference: Where to Find Things

## "Where do I change...?"

### File and Directory Navigation
**File:** `autoload/aliases-navigation.zsh`
- ls, ll, la, lsa (file listing)
- .., ..., 1-9 (directory navigation)
- Directory stack settings (auto_pushd)

### Shell Configuration
**File:** `autoload/aliases-shell.zsh`
- sz, ez, cdz (shell shortcuts)
- C, G, L, CP, J, D (global pipe aliases)

### Tool Shortcuts and Utilities
**File:** `autoload/aliases-tools.zsh`
- g, v, u, d, cat, week (tool shortcuts)
- genpassword, skeygen, sha256sum (security)
- brewdump (brew utilities)

### Git Configuration
**File:** `autoload/development.zsh`
- cdg (git root navigation)
- vscode alias
- Git diff-so-fancy config
- Git default branch config

### History Settings
**File:** `autoload/history.zsh`
- History size (SAVEHIST, HISTSIZE)
- History behavior (append, dedupe)
- History filtering (ignore space, etc.)

### Shell Options and Integrations
**File:** `setup-config.zsh`
- Shell options (AUTO_CD, completealiases, etc.)
- PATH configuration
- zoxide integration
- fzf configuration

### Plugin Loading
**File:** `setup-deps.zsh`
- Syntax highlighting
- History substring search
- Autosuggestions
- Powerlevel10k theme

### User Plugins
**File:** `~/.zshrc`
- scmpuff (numbered git status, `gs`; replaced scm_breeze)
- nvm
- Kiro CLI integration

## Common Tasks

### Add a new alias
1. Determine category: navigation, shell, or tools?
2. Edit appropriate file in `autoload/`
3. Add to relevant section
4. Run `sz` to reload

### Change git settings
- Edit `autoload/development.zsh`
- Git config commands are conditional (only run if not set)

### Modify history behavior
- Edit `autoload/history.zsh`
- All history options in one place

### Add a new plugin
- If from homebrew: add to `setup-deps.zsh`
- If user-specific: add to `~/.zshrc`

### Change shell startup behavior
- Edit `setup-config.zsh`
- Shell options, PATH, tool integrations

## File Organization Principle

**Library files** (`setup-*.zsh`, `autoload/*.zsh`):
- Shared configuration
- Should work for anyone
- Documented with headers and sections

**User file** (`~/.zshrc`):
- Personal preferences
- User-specific plugins
- Machine-specific settings
