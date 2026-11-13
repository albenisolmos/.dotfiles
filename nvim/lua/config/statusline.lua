local api = vim.api

local mode_map = {
	["n"] = "N",
	["no"] = "NOPERATOR",
	["v"] = "V",
	["V"] = "VLINE",
	[""] = "VBLOCK",
	["s"] = "SELECT",
	["S"] = "SLINE",
	[""] = "SBLOCK",
	["i"] = "I",
	["R"] = "R",
	["Rv"] = "VREPLACE",
	["c"] = "CMD",
	["cv"] = "VIM EX",
	["ce"] = "EX",
	["r"] = "PROMPT",
	["rm"] = "MORE",
	["r?"] = "CONFIRM",
	["!"] = "!",
	["t"] = "</>",
}

local function hl(group, text)
	-- Formats the text with the highlight group and resets after.
	return string.format("%%#%s#%s%%*", group, text)
end

local function branch()
	local branch = nil
	local result = vim.system({ "git", "branch", "--show-current" }, {
		cwd = vim.fn.getcwd(),
		text = true,
	}):wait()

	if result.code == 0 and result.stdout and result.stdout ~= "" then
		branch = vim.trim(result.stdout) -- Trim whitespace
	end

	return branch and " ⌥ " .. branch or ""
end

local function lsp()
	local count = {}
	local errors = ""
	local warnings = ""
	local hints = ""
	local info = ""
	local levels = {
		errors = "Error",
		warnings = "Warn",
		info = "Info",
		hints = "Hint",
	}

	for k, level in pairs(levels) do
		count[k] = vim.tbl_count(vim.diagnostic.get(0, { severity = level }))
	end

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

local function fileformat()
	local ff = vim.bo.fileformat
	return ff == "unix" and "𝕏 " .. ff or "田 " .. ff
end

local function mode()
	local new_mode = api.nvim_get_mode().mode
	return "[" .. (mode_map[new_mode] or new_mode) .. "]"
end

local function statusline()
	local padding = " "

	return table.concat({
		padding,
		mode(),
		padding,
		" %f\z
		%( %R%)%( %H%)%( %M%)\z",
		"%=", -- right side
		lsp(),
		padding,
		fileformat(),
		branch(),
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
