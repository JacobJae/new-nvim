local opt = vim.opt

-- General
opt.mouse = "a"                    -- Enable mouse support
opt.clipboard = "unnamedplus"      -- Use system clipboard
opt.swapfile = false               -- Don't use swapfile
opt.completeopt = "menuone,noinsert,noselect"

-- UI
opt.number = true                  -- Show line numbers
opt.relativenumber = true          -- Relative line numbers
opt.showmatch = true               -- Highlight matching parenthesis
opt.cursorline = true              -- Highlight current line
opt.termguicolors = true           -- Enable 24-bit RGB colors
opt.laststatus = 3                 -- Global statusline
opt.signcolumn = "yes"             -- Always show sign column

-- Search
opt.ignorecase = true              -- Ignore case when searching
opt.smartcase = true               -- Unless uppercase in search term
opt.hlsearch = true                -- Highlight search results
opt.incsearch = true               -- Incremental search

-- Indentation
opt.expandtab = true               -- Use spaces instead of tabs
opt.shiftwidth = 4                 -- Shift 4 spaces when tab
opt.tabstop = 4                    -- 1 tab == 4 spaces
opt.smartindent = true             -- Autoindent new lines

-- Performance
opt.updatetime = 300               -- Faster completion
opt.timeoutlen = 400               -- Time to wait for mapped sequence

-- Splits
opt.splitright = true              -- Vertical split to the right
opt.splitbelow = true              -- Horizontal split to the bottom

-- Scroll
opt.scrolloff = 8                  -- Lines to keep above/below cursor
opt.sidescrolloff = 8              -- Columns to keep left/right of cursor
