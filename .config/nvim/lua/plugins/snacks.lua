return {
	"folke/snacks.nvim",
	lazy = false,
	---@type snacks.Config
	opts = {
		scope = {
			-- your scope configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
		},
		lazygit = {
			-- your lazygit configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
			enabled = true,
		},
	},
	keys = {
		{
			"<leader>gg",
			function()
				Snacks.lazygit()
			end,
			desc = "Lazygit",
		},
	},
}
