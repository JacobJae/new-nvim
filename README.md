# Neovim Configuration for Go and Python Development

A full-featured Neovim configuration optimized for Go and Python development using Lua and lazy.nvim.

## Features

- **LSP Support**: Full Language Server Protocol integration with gopls (Go) and pyright (Python)
- **Autocompletion**: Intelligent code completion with nvim-cmp
- **Syntax Highlighting**: Advanced syntax highlighting with Treesitter
- **Formatting**: Auto-formatting on save with conform.nvim (gofumpt, black, isort)
- **Linting**: Real-time linting with nvim-lint (golangcilint, pylint, mypy)
- **Debugging**: DAP integration for Go (delve) and Python
- **File Explorer**: nvim-tree for browsing project files
- **Fuzzy Finder**: Telescope for finding files, text, and more
- **Git Integration**: Gitsigns for git hunks and status
- **UI Enhancements**: Beautiful statusline, bufferline, and tokyonight theme

## Prerequisites

Before installing, ensure you have:

1. **Neovim 0.9.0+**
   ```bash
   nvim --version
   ```

2. **Git**
   ```bash
   git --version
   ```

3. **Node.js** (for some LSP servers)
   ```bash
   node --version
   ```

4. **Python 3** and pip
   ```bash
   python3 --version
   ```

5. **Go** (if developing in Go)
   ```bash
   go version
   ```

6. **A C compiler** (for building telescope-fzf-native)
   - macOS: Xcode Command Line Tools (`xcode-select --install`)
   - Linux: gcc/g++ (`sudo apt install build-essential`)

## Installation

1. **Backup existing Neovim config** (if you have one):
   ```bash
   mv ~/.config/nvim ~/.config/nvim.backup
   ```

2. **Copy this config to ~/.config**:
   ```bash
   cp -r nvim ~/.config/
   ```

3. **Start Neovim**:
   ```bash
   nvim
   ```

4. **Wait for plugins to install**: lazy.nvim will automatically install all plugins on first launch.

5. **Install language servers and tools**: After plugins install, run:
   ```vim
   :Mason
   ```

   The following will be auto-installed, but you can manually install:
   - `gopls` (Go LSP)
   - `pyright` (Python LSP)
   - `lua_ls` (Lua LSP)
   - `delve` (Go debugger)
   - `debugpy` (Python debugger)

6. **Install formatters and linters** (system-wide):

   **For Go**:
   ```bash
   go install mvdan.cc/gofumpt@latest
   go install golang.org/x/tools/cmd/goimports@latest
   go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
   ```

   **For Python**:
   ```bash
   pip3 install black isort pylint mypy
   ```

7. **Install Treesitter parsers**: In Neovim, run:
   ```vim
   :TSInstall go python lua vim vimdoc
   ```

## Key Mappings

### General

| Key | Mode | Action |
|-----|------|--------|
| `<Space>` | n | Leader key |
| `<leader>w` | n | Save file |
| `<leader>q` | n | Quit |
| `<Ctrl-h/j/k/l>` | n | Navigate windows |
| `<Shift-h/l>` | n | Previous/next buffer |
| `<Esc>` | n | Clear search highlights |

### File Explorer

| Key | Mode | Action |
|-----|------|--------|
| `<leader>e` | n | Toggle file explorer |
| `<leader>ef` | n | Find current file in explorer |

### Fuzzy Finding (Telescope)

| Key | Mode | Action |
|-----|------|--------|
| `<leader>ff` | n | Find files |
| `<leader>fg` | n | Live grep |
| `<leader>fb` | n | Find buffers |
| `<leader>fh` | n | Help tags |
| `<leader>fr` | n | Recent files |
| `<leader>fs` | n | Document symbols |
| `<leader>fd` | n | Diagnostics |

### LSP

| Key | Mode | Action |
|-----|------|--------|
| `gd` | n | Go to definition |
| `gD` | n | Go to declaration |
| `gi` | n | Go to implementation |
| `gr` | n | Show references |
| `K` | n | Hover documentation |
| `<leader>rn` | n | Rename symbol |
| `<leader>ca` | n | Code action |
| `<leader>f` | n | Format buffer |
| `[d` / `]d` | n | Previous/next diagnostic |
| `<leader>d` | n | Show diagnostics |

### Debugging

| Key | Mode | Action |
|-----|------|--------|
| `<leader>db` | n | Toggle breakpoint |
| `<leader>dc` | n | Continue |
| `<leader>di` | n | Step into |
| `<leader>do` | n | Step over |
| `<leader>dO` | n | Step out |
| `<leader>dr` | n | Toggle REPL |
| `<leader>dt` | n | Toggle debug UI |

### Git

| Key | Mode | Action |
|-----|------|--------|
| `]h` / `[h` | n | Next/previous hunk |
| `<leader>hs` | n | Stage hunk |
| `<leader>hr` | n | Reset hunk |
| `<leader>hp` | n | Preview hunk |
| `<leader>hb` | n | Blame line |

### Formatting & Linting

| Key | Mode | Action |
|-----|------|--------|
| `<leader>mp` | n/v | Format file or range |
| `<leader>l` | n | Trigger linting |

## Go-Specific Features

- **LSP**: gopls with unused params analysis and gofumpt formatting
- **Formatting**: gofumpt + goimports (auto on save)
- **Linting**: golangci-lint
- **Debugging**: Delve debugger integration
- **Test Support**: Built-in go test support via DAP

## Python-Specific Features

- **LSP**: pyright with type checking
- **Formatting**: black + isort (auto on save)
- **Linting**: pylint + mypy for type checking
- **Debugging**: debugpy integration
- **Virtual Environment**: Auto-detects and uses project venv

## Customization

### Change Colorscheme

Edit `nvim/lua/plugins/ui.lua`:
```lua
vim.cmd([[colorscheme tokyonight]])  -- Change to your preferred theme
```

### Adjust Indentation

Edit `nvim/lua/config/options.lua`:
```lua
opt.shiftwidth = 4  -- Change to 2 for 2-space indentation
opt.tabstop = 4     -- Change to 2 for 2-space tabs
```

### Add More Languages

1. Add LSP server to `nvim/lua/plugins/lsp.lua`
2. Add Treesitter parser to `nvim/lua/plugins/treesitter.lua`
3. Add formatter to `nvim/lua/plugins/formatting.lua`
4. Add linter to `nvim/lua/plugins/linting.lua`

## Troubleshooting

### Plugins not installing
Run `:Lazy sync` to synchronize plugins.

### LSP not working
1. Check if language server is installed: `:Mason`
2. Check LSP status: `:LspInfo`
3. Restart LSP: `:LspRestart`

### Formatters/linters not working
Ensure they're installed system-wide (see Installation step 6).

### Treesitter errors
Update parsers: `:TSUpdate`

## Structure

```
nvim/
├── init.lua                   # Entry point
├── lua/
│   ├── config/
│   │   ├── lazy.lua          # Plugin manager bootstrap
│   │   ├── options.lua       # General settings
│   │   └── keymaps.lua       # Key mappings
│   └── plugins/
│       ├── lsp.lua           # LSP configuration
│       ├── cmp.lua           # Completion
│       ├── treesitter.lua    # Syntax highlighting
│       ├── telescope.lua     # Fuzzy finder
│       ├── nvim-tree.lua     # File explorer
│       ├── formatting.lua    # Code formatting
│       ├── linting.lua       # Linting
│       ├── dap.lua           # Debugging
│       └── ui.lua            # UI enhancements
└── README.md                  # This file
```

## Resources

- [Neovim Documentation](https://neovim.io/doc/)
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [LSP Configuration](https://github.com/neovim/nvim-lspconfig)
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
