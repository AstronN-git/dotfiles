LAZY_PLUGIN_SPEC = {
    {
	"rose-pine/neovim",
	name = "rose-pine",
	config = function()
		vim.cmd("colorscheme rose-pine")
	end
},
{
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate'
},
{
    "mason-org/mason.nvim",
    opts = {}
},
{
    "neovim/nvim-lspconfig",
  },
}

function spec(item)
	table.insert(LAZY_PLUGIN_SPEC, { import = item })
end
