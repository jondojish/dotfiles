return {
	"kylechui/nvim-surround",
	version = "*", -- Use for stability; omit to use `main` branch for the latest features
	event = "VeryLazy",
	-- v4 sets its default keymaps at plugin-load time (plugin/nvim-surround.lua),
	-- gated on this global. It must be set before the plugin loads, hence `init`.
	init = function()
		vim.g.nvim_surround_no_mappings = true
	end,
	config = function()
		require("nvim-surround").setup({})

		-- v4 removed the `keymaps` field from setup(); bind the <Plug> mappings directly.
		local map = vim.keymap.set
		map("i", "<C-g>s", "<Plug>(nvim-surround-insert)", { desc = "Surround insert" })
		map("i", "<C-g>S", "<Plug>(nvim-surround-insert-line)", { desc = "Surround insert line" })
		map("n", "ys", "<Plug>(nvim-surround-normal)", { desc = "Surround motion" })
		map("n", "yss", "<Plug>(nvim-surround-normal-cur)", { desc = "Surround current line" })
		map("n", "yS", "<Plug>(nvim-surround-normal-line)", { desc = "Surround motion, new lines" })
		map("n", "ySS", "<Plug>(nvim-surround-normal-cur-line)", { desc = "Surround current line, new lines" })
		map("x", "S", "<Plug>(nvim-surround-visual)", { desc = "Surround selection" })
		map("x", "gS", "<Plug>(nvim-surround-visual-line)", { desc = "Surround selection, new lines" })
		map("n", "d<leader>s", "<Plug>(nvim-surround-delete)", { desc = "Delete surrounding pair" })
		map("n", "c<leader>s", "<Plug>(nvim-surround-change)", { desc = "Change surrounding pair" })
		map("n", "mcS", "<Plug>(nvim-surround-change-line)", { desc = "Change surrounding pair, new lines" })
	end,
}

--     Old text                    Command         New text
-- --------------------------------------------------------------------------------
--     surr*ound_words             ysiw)           (surround_words)
--     *make strings               ys$"            "make strings"
--     [delete ar*ound me!]        ds]             delete around me!
--     remove <b>HTML t*ags</b>    dst             remove HTML tags
--     'change quot*es'            cs'"            "change quotes"
--     <b>or tag* types</b>        csth1<CR>       <h1>or tag types</h1>
--     delete(functi*on calls)     dsf             function calls
