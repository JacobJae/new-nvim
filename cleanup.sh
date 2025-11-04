#!/bin/bash
# Neovim cleanup script - removes all config, plugins, cache, and state

echo "🧹 Cleaning up Neovim..."

# Backup existing config if it exists
if [ -d ~/.config/nvim ]; then
    echo "📦 Backing up existing config to ~/.config/nvim.backup.$(date +%s)"
    mv ~/.config/nvim ~/.config/nvim.backup.$(date +%s)
fi

# Remove Neovim data directories
echo "🗑️  Removing Neovim data directories..."

if [ -d ~/.local/share/nvim ]; then
    echo "  - Removing ~/.local/share/nvim (plugins)"
    rm -rf ~/.local/share/nvim
fi

if [ -d ~/.local/state/nvim ]; then
    echo "  - Removing ~/.local/state/nvim (state)"
    rm -rf ~/.local/state/nvim
fi

if [ -d ~/.cache/nvim ]; then
    echo "  - Removing ~/.cache/nvim (cache)"
    rm -rf ~/.cache/nvim
fi

# Clean up Treesitter parsers specifically (in case of corruption)
echo "🌳 Cleaning Treesitter parsers..."
if [ -d ~/.local/share/nvim/lazy/nvim-treesitter/parser ]; then
    echo "  - Removing Treesitter parsers"
    rm -rf ~/.local/share/nvim/lazy/nvim-treesitter/parser
fi

if [ -d ~/.local/share/nvim/lazy/nvim-treesitter/parser-info ]; then
    echo "  - Removing Treesitter parser info"
    rm -rf ~/.local/share/nvim/lazy/nvim-treesitter/parser-info
fi

# Clean up any leftover tmp directories from failed extractions
echo "🧼 Cleaning Treesitter temp directories..."
find ~/.local/share/nvim -name "tree-sitter-*-tmp" -type d -exec rm -rf {} + 2>/dev/null
find ~ -maxdepth 1 -name "tree-sitter-*-tmp" -type d -exec rm -rf {} + 2>/dev/null

echo "✅ Neovim cleanup complete!"
echo ""
echo "To install the new config, run:"
echo "  cp -r $(pwd)/nvim ~/.config/"
