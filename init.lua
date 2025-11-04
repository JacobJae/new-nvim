-- Set leader keys BEFORE loading lazy.nvim
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load core configuration
require("config.lazy")      -- Plugin manager bootstrap
require("config.options")   -- General options
require("config.keymaps")   -- Key mappings
