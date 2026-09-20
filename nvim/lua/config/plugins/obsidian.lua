return {
	"obsidian-nvim/obsidian.nvim",
	version = "*", -- recommended, use latest release
	lazy = true,
	ft = "markdown",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	opts = {
		workspaces = {
			{
				name = "olmos-notes",
				path = "~/OneDrive/Documentos/olmos-notes", -- update to your vault path
			},
		},
		-- optional: disable legacy commands if preferred
		legacy_commands = false,
	},
}
