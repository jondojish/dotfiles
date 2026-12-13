return {
	"folke/noice.nvim",
	event = "VeryLazy",
	opts = {
		-- add any options here
	},
	dependencies = {
		-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
		"MunifTanjim/nui.nvim",
		-- Notifications are rendered by Snacks.notifier (see plugins/snacks.lua);
		-- noice's own notify view is disabled below.
	},
	config = function()
		require("noice").setup({
			-- Let Snacks.notifier own `vim.notify` instead of noice's notify view.
			notify = {
				enabled = false,
			},
			lsp = {
				-- override markdown rendering so that **cmp** and other plugins use **Treesitter**
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
					["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
				},
			},
			-- you can enable a preset for easier configuration
			presets = {
				bottom_search = true, -- use a classic bottom cmdline for search
				command_palette = true, -- position the cmdline and popupmenu together
				long_message_to_split = true, -- long messages will be sent to a split
				inc_rename = false, -- enables an input dialog for inc-rename.nvim
				lsp_doc_border = true, -- add a border to hover docs and signature help
			},

			views = {
				-- noice doesn't shrink cursor-relative popups to fit, so the default 120 overflows splits
				hover = {
					size = { max_width = 80 },
				},
			},

			routes = {
				{
					filter = {
						any = {

							{
								event = "notify",
								find = "position_encoding param is required",
							},
							{
								event = "msg_show",
								find = "vim.lsp.util.jump_to_location is deprecated",
							},
						},
					},
					opts = { skip = true },
				},
			},
		})
	end,
}
