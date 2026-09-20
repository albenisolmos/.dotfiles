-- 	sync_install = false,
-- 	indent = {
-- 		enable = true,
-- 	},
-- 	highlight = {
-- 		enable = true,
-- 		additional_vim_regex_highlighting = false,
-- 	},
-- 	incremental_selection = {
-- 		enable = true,
-- 		keymaps = {
-- 			init_selection = "<CR>",
-- 			scope_incremental = "<CR>",
-- 			node_incremental = "<Tab>",
-- 			node_decremental = "<S-Tab>",
-- 		},
-- 	},
-- 	textobjects = {
-- 		select = {
-- 			enable = true,
-- 			-- Automatically jump forward to textobj, similar to targets.vim
-- 			lookahead = true,
-- 			keymaps = {
-- 				["as"] = { querys = "@scope", query_group = "locals", desc = "Select scope" },
-- 				["am"] = {
-- 					query = "@function.outer",
-- 					desc = "Select outer part of a method/function definition",
-- 				},
-- 				["im"] = {
-- 					query = "@function.inner",
-- 					desc = "Select inner part of a method/function definition",
-- 				},
-- 			},
-- 		},
-- 		swap = {
-- 			enable = true,
-- 			swap_next = {
-- 				["<leader>a"] = "@parameter.inner", -- swap parameters/argument with next
-- 				["<leader>nm"] = "@function.outer", -- swap function with next
-- 			},
-- 			swap_previous = {
-- 				["<leader>A"] = "@parameter.inner", -- swap parameters/argument with prev
-- 				["<leader>pm"] = "@function.outer", -- swap function with previous
-- 			},
-- 		},
-- 	},
-- 	})
-- end

vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		-- Intenta activar TreeSitter de forma segura si hay un parser disponible
		pcall(vim.treesitter.start)
	end,
})
