#!/usr/bin/env zsh
# Cleanup script to remove old configuration files after verifying new structure works

echo "This will remove the old aliases.zsh and directories.zsh files."
echo "Make sure you've tested the new structure first!"
echo ""
echo "Files to be removed:"
echo "  - autoload/aliases.zsh"
echo "  - autoload/directories.zsh"
echo ""
echo "Backup files will remain:"
echo "  - autoload/aliases.zsh.old"
echo "  - autoload/directories.zsh.old"
echo ""

if read -q "choice?Continue? (y/n): "; then
    echo ""
    rm -f "$(dirname $0)/autoload/aliases.zsh"
    rm -f "$(dirname $0)/autoload/directories.zsh"
    echo "✓ Old files removed"
    echo "✓ Backups preserved as .old files"
else
    echo ""
    echo "Cancelled"
fi
