local api = vim.api

local colors = {
	normal = "#626262",
	insert = "#FFAD57",
	visual = "#B16286",
	cmd = "#B16286",
}

local color_for_modes = {
	i = colors.insert,
	v = colors.visual,
	c = colors.cmd,
}

local mode_map = {
	["n"] = "N",
	["no"] = "n·operator pending",
	["v"] = "V",
	["V"] = "V·Line",
	[""] = "❑", -- V Block
	["s"] = "Select",
	["S"] = "S·Line",
	[""] = "S·Block",
	["i"] = "✎",
	["R"] = "R",
	["Rv"] = "V·Replace",
	["c"] = "CMD",
	["cv"] = "Vim Ex",
	["ce"] = "EX",
	["r"] = "Prompt",
	["rm"] = "MORE",
	["r?"] = "Confirm",
	["!"] = "!",
	["t"] = "</>",
}

local function hl(group, text)
	-- Formats the text with the highlight group and resets after.
	return string.format("%%#%s#%s%%*", group, text)
end

local function get_git_branch_system()
	-- Run git command to get branch name
	local result = vim.system({ "git", "branch", "--show-current" }, {
		cwd = vim.fn.getcwd(),
		text = true,
	}):wait()

	if result.code == 0 and result.stdout and result.stdout ~= "" then
		-- Trim whitespace and return
		return vim.trim(result.stdout)
	end

	return nil
end

local function lsp()
	local count = {}
	local levels = {
		errors = "Error",
		warnings = "Warn",
		info = "Info",
		hints = "Hint",
	}

	for k, level in pairs(levels) do
		count[k] = vim.tbl_count(vim.diagnostic.get(0, { severity = level }))
	end

	local errors = ""
	local warnings = ""
	local hints = ""
	local info = ""

	if count["errors"] ~= 0 then
		errors = hl("LspDiagnosticsSignError", " ✖ " .. count["errors"])
	end
	if count["warnings"] ~= 0 then
		warnings = hl("LspDiagnosticsSignWarning", "  " .. count["warnings"])
	end
	if count["hints"] ~= 0 then
		hints = hl("LspDiagnosticsSignHint", " ✱ " .. count["hints"])
	end
	if count["info"] ~= 0 then
		info = hl("LspDiagnosticsSignInformation", " ⓘ " .. count["info"])
	end

	return table.concat({ errors, warnings, hints, info })
end

local function statusline()
	local padding = " "
	local new_mode = api.nvim_get_mode().mode
	local branch = get_git_branch_system()
	branch = branch and " ⌥ " .. branch or ""

	return table.concat({
		padding,
		mode_map[new_mode] or new_mode,
		padding,
		" %f\z
		%( %R%)%( %H%)%( %M%)\z",
		"%=", -- right side
		lsp(),
		padding,
		branch,
		padding,
		"  ",
		"%{fnamemodify(getcwd(),':t')}",
		padding,
	})
end

local augroup = api.nvim_create_augroup("Statusline", { clear = true })
api.nvim_create_autocmd("ModeChanged", {
	group = augroup,
	callback = function()
		vim.opt.statusline = statusline()
	end,
})

vim.opt.statusline = statusline()
