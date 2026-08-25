-- ========================================================================== --
-- 1. BASE SYSTEM OPTIONS (Line Numbers & Interface Settings)                 --
-- ========================================================================== --
vim.opt.number = true          -- Show absolute line numbers
vim.opt.relativenumber = true  -- Relative line numbers for blazing fast jumps
vim.opt.mouse = 'a'            -- Allow mouse selection/scrolling if needed
vim.opt.clipboard = 'unnamedplus' -- Link Neovim clipboard natively to system clipboard

-- Python Indentation Standard Settings (PEP 8 Compliant)
vim.opt.tabstop = 4            -- Number of spaces a tab counts for
vim.opt.shiftwidth = 4         -- Number of spaces used for autoindent
vim.opt.expandtab = true       -- Convert tabs explicitly into spaces
vim.opt.smartindent = true     -- Insert indents automatically based on code structure

-- Visual Polish
vim.opt.termguicolors = true   -- Enable true color support
vim.opt.signcolumn = 'yes'     -- Keep left column open to prevent text jumping

-- Set Space as your leader key
vim.g.mapleader = ' '

-- ========================================================================== --
-- 2. AUTOMATED PLUGIN MANAGEMENT (Lazy.nvim bootstrapping)                    --
-- ========================================================================== --
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- SAFETY CHECK: If lazy isn't downloaded yet, stop here so it doesn't crash
local status_ok, lazy = pcall(require, "lazy")
if not status_ok then
  print("Initializing package engine... Please restart Neovim in a few seconds!")
  return
end

-- Define Plugins Essential For Learning Python
lazy.setup({
  -- The Theme (Matches your dark slate/Nord aesthetic)
  { "shaunsingh/nord.nvim", lazy = false, priority = 1000, 
    config = function() vim.cmd([[colorscheme nord]]) end 
  },

  -- Syntax Highlighting Engine
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "python", "lua", "bash", "json" },
        highlight = { enable = true }, -- Fixed syntax field name from enabled to enable
      })
    end
  },

  -- The Python IDE Brains (LSP, Autocomplete, and Package Management)
  { "williamboman/mason.nvim", config = true },
  { "williamboman/mason-lspconfig.nvim" },
  { "neovim/nvim-lspconfig",
    config = function()
      require("mason-lspconfig").setup({ ensure_installed = { "pyright" } })
      require("lspconfig").pyright.setup({})
    end
  },

  -- Clean Status Line at the bottom of the editor
  { "nvim-lualine/lualine.nvim", config = true },
})

-- ========================================================================== --
-- 3. CUSTOM BOOT.DEV UTILITY KEYMAPS                                         --
-- ========================================================================== --
-- Press Space + e to cleanly toggle a tree layout file navigator on the left
vim.keymap.set('n', '<leader>e', ':Ex<CR>', { silent = true })

-- Press Space + r to immediately run your current Python script live
vim.keymap.set('n', '<leader>r', ':w<CR>:!python3 %<CR>', { silent = true })

