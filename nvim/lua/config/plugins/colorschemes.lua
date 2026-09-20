local hl = vim.api.nvim_set_hl
local function link(group, link_group)
	vim.api.nvim_set_hl(0, group, { link = link_group })
end

local function get_hightlight(name)
	local ret = vim.api.nvim_get_hl_by_name(name, true)
	ret.foreground = ret.foreground and string.format("#%06x", ret.foreground)
	ret.background = ret.background and string.format("#%06x", ret.background)
	return ret
end

return {
	{
		"kyza0d/xeno.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("xeno").new_theme("sol", {
				background = "#000000",
				accent = "#BB4430",
			})

			vim.cmd("colorscheme sol")

			hl(0, "StatusLine", { bg = nil })
			hl(0, "NormalNC", { bg = nil })
			hl(0, "NormalFloat", { bg = "#101010" })
			hl(0, "FloatBorder", { bg = "#101010" })
			hl(0, "FloatShadow", { bg = "#050505" })
			hl(0, "TabLine", { bg = nil })
			hl(0, "TabLineFill", { bg = nil })
			hl(0, "TabLineSel", {
				bg = get_hightlight("CursorLine").background,
				sp = get_hightlight("CursorLineNr").foreground,
				undercurl = true,
			})
			link("TelescopeNormal", "NormalFloat")
			link("TelescopeBorder", "FloatBorder")
			link("TelescopePromptBorder", "FloatBorder")
			link("TelescopeResultsBorder", "FloatBorder")
			link("TelescopePreviewBorder", "FloatBorder")
			link("TelescopeResultsNormal", "NormalFloat")
			link("TelescopePromptPrefix", "NormalFloat")
			link("TelescopePromptCounter", "Comment")
			link("TelescopePromptTitle", "NormalFloat")
			link("TelescopePromptNormal", "NormalFloat")
			link("TelescopeTitle", "NormalFloat")
			link("TelescopeSelectionCaret", "TelescopeSelection")
			link("FloatermBorder", "FloatBorder")
			link("Floaterm", "NormalFloat")

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "TelescopePrompt",
				callback = function()
					-- Obliga a que CursorLine se vea exactamente igual que tu prompt
					vim.cmd("setlocal winhl=CursorLine:TelescopePromptNormal")
				end,
			})
		end,
	},
}
