return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.icons" },
	ft = { "markdown" },
	opts = { enabled = false },
	keys = {
		{
			"<leader>mm",
			function()
				require("render-markdown").buf_toggle()
			end,
			ft = "markdown",
			desc = "Markdown toggle render buffer",
		},
	},
}
