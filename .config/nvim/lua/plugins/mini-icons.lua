-- Icon provider for snacks (picker/explorer) and lualine. mini.icons has much
-- broader coverage than nvim-web-devicons (e.g. .gitignore, .properties), and
-- snacks prefers it. Mock nvim-web-devicons so every plugin uses mini.icons.
return {
	"echasnovski/mini.icons",
	lazy = true,
	opts = {},
	init = function()
		package.preload["nvim-web-devicons"] = function()
			require("mini.icons").mock_nvim_web_devicons()
			return package.loaded["nvim-web-devicons"]
		end
	end,
}
