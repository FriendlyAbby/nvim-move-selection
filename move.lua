
local api = vim.api
local cmd = vim.cmd
local keybind = vim.keymap.set
local termcodes = api.nvim_replace_termcodes

local function actions_indent_current_line()
	api.nvim_feedkeys(termcodes("==", true, false, true), "n", false)
end

keybind({"v", "x"}, "J", "", {
	callback = function ()
		local count = vim.v.count1
		local codes = termcodes(
			string.format(
				[[:<C-u>execute "'<,'>m '>+%d"<CR>gv=gv]],
				count
			),
			true, false, true
		)
		api.nvim_feedkeys(codes, "n", false)
	end,
	desc = "move chunk down",
	silent = true,
})

keybind("n", "J", "", {
	callback = function ()
		local target = "+" .. vim.v.count1
		cmd.move (target)
		actions_indent_current_line()
	end,
	desc = "move line down",
	silent = true,
})

keybind({"v", "x"}, "K", "", {
	callback = function ()
		local codes = termcodes(
			string.format(
				[[:<C-u>execute "'<,'>m '<-%d"<CR>gv=gv]],
				vim.v.count1 + 1
			),
			true, false, true
		)
		api.nvim_feedkeys(codes, "n", false)
	end,
	desc = "move chunk up",
	silent = true,
})

keybind("n", "K", "", {
	noremap = true,
	callback = function ()
		cmd 'execute "m -" . (v:count1 + 1)'
		actions_indent_current_line()
	end,
	silent = true,
	desc = "move line up",
})
