require "launch"
require "plugins.lazy"

vim.lsp.config.tinymist = {
  cmd = { "tinymist" },
  filetypes = { "typst" },
  root_markers = { ".git", "main.typ" },
  
  settings = {
    formatterMode = "typstyle",      
    exportPdf = "onSave",            
  },
  
  capabilities = {
    offsetEncoding = { "utf-8", "utf-16" },
  },
}


vim.lsp.enable("tinymist")

local opt = vim.opt

-- Line numbers
opt.number = true          -- Show line numbers
opt.relativenumber = true  -- Show relative line numbers

-- Tabs & Indentation
opt.tabstop = 4            -- Number of spaces a tab counts for
opt.softtabstop = 4        -- Number of spaces a tab counts for while editing
opt.shiftwidth = 4         -- Size of an indent
opt.expandtab = true       -- Convert tabs to spaces

-- Search & Interface
opt.ignorecase = true      -- Ignore case in search patterns
opt.smartcase = true       -- Override ignorecase if search contains capitals
opt.termguicolors = true   -- Enable 24-bit RGB colors
opt.signcolumn = "yes"     -- Always show the sign column (prevents text shifting)
opt.cursorline = true      -- Highlight the current line
