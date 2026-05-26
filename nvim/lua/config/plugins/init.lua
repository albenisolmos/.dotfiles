local config = require("config")

return {
	{ "kyazdani42/nvim-web-devicons", lazy = true },
	{ "j-hui/fidget.nvim", config = true },
	{ "tpope/vim-fugitive", cmd = { "Git" } },
	{ "mbbill/undotree", lazy = true },
	{
		"shortcuts/no-neck-pain.nvim",
		cmd = { "NoNeckPain" },
		keys = {
			{ "<leader>np", "<cmd>NoNeckPain<cr>" },
		},
		config = function()
			require("no-neck-pain").setup({
				buffers = {
					wo = {
						fillchars = "eob: ,vert: ",
					},
				},
			})
		end,
	},
	{
		"obsidian-nvim/obsidian.nvim",
		version = "*",
		opts = {
			frontmatter = { enabled = false }, -- globally
			legacy_commands = false,
			workspaces = {
				{
					name = "olmos-notes",
					path = "C:\\Users\\alben\\OneDrive\\Documentos\\olmos-notes",
				},
			},
		},
	},
	{ "m4xshen/smartcolumn.nvim", config = true },
	{ "lambdalisue/suda.vim", cmd = { "Suda" } },
	"tpope/vim-repeat",
	-- Pairs
	{ "yorickpeterse/nvim-tree-pairs", config = true },
	{ "windwp/nvim-autopairs", config = true },
	{ "kylechui/nvim-surround", config = true },
	{
		"mattn/emmet-vim",
		ft = config.emmet_filetypes,
	},
}
