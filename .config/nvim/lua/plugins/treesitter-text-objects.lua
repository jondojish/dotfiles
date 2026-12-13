return {
	"nvim-treesitter/nvim-treesitter-textobjects",
	branch = "main",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	event = "BufReadPre",
	config = function()
		require("nvim-treesitter-textobjects").setup({
			select = {
				lookahead = true,
				include_surrounding_whitespace = false,
			},
			move = {
				set_jumps = true,
			},
		})

		-- Selection text objects
		local select = require("nvim-treesitter-textobjects.select")
		local selections = {
			["af"] = "@function.outer",
			["if"] = "@function.inner",
			["a="] = "@assignment.rhs",
			["i="] = "@assignment.lhs",
			["ac"] = "@class.outer",
			["ic"] = "@class.inner",
			["am"] = "@call.outer",
			["im"] = "@call.inner",
			["aa"] = "@parameter.outer",
			["ia"] = "@parameter.inner",
		}
		for lhs, capture in pairs(selections) do
			vim.keymap.set({ "x", "o" }, lhs, function()
				select.select_textobject(capture, "textobjects")
			end)
		end

		-- Movement text objects
		local move = require("nvim-treesitter-textobjects.move")
		local movements = {
			["]f"] = { move.goto_next_start, "@function.outer", "Next function start" },
			["]c"] = { move.goto_next_start, "@class.outer", "Next class start" },
			["]F"] = { move.goto_next_end, "@function.outer", "Next function end" },
			["]C"] = { move.goto_next_end, "@class.outer", "Next class end" },
			["[f"] = { move.goto_previous_start, "@function.outer", "Prev function start" },
			["[c"] = { move.goto_previous_start, "@class.outer", "Prev class start" },
			["[F"] = { move.goto_previous_end, "@function.outer", "Prev function end" },
			["[C"] = { move.goto_previous_end, "@class.outer", "Prev class end" },
		}
		for lhs, spec in pairs(movements) do
			vim.keymap.set({ "n", "x", "o" }, lhs, function()
				spec[1](spec[2], "textobjects")
			end, { desc = spec[3] })
		end

		-- Repeatable moves
		local ts_repeat_move = require("nvim-treesitter-textobjects.repeatable_move")

		-- vim way: ; goes to the direction you were moving.
		vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat_move.repeat_last_move)
		vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat_move.repeat_last_move_opposite)

		-- make builtin f, F, t, T also repeatable with ; and ,
		vim.keymap.set({ "n", "x", "o" }, "f", ts_repeat_move.builtin_f_expr, { expr = true })
		vim.keymap.set({ "n", "x", "o" }, "F", ts_repeat_move.builtin_F_expr, { expr = true })
		vim.keymap.set({ "n", "x", "o" }, "t", ts_repeat_move.builtin_t_expr, { expr = true })
		vim.keymap.set({ "n", "x", "o" }, "T", ts_repeat_move.builtin_T_expr, { expr = true })
	end,
}
