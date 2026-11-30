require("config.lazy")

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

opt.clipboard = "unnamedplus" -- Use to system clipboard

vim.cmd.colorscheme "catppuccin-mocha" -- Catppuccin Color Scheme

vim.api.nvim_create_autocmd('FileType', {
  pattern = { '*' },
  callback = function(args) pcall(vim.treesitter.start, args.buf) end,
})

vim.diagnostic.config({
    virtual_text = {
        prefix = "",
        spacing = 4
    },
    severity_sort = true,
})
