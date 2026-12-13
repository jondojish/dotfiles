return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			require("catppuccin").setup({
				flavour = "mocha", -- latte, frappe, macchiato, mocha
				-- background = { -- :h background
				--     light = "latte",
				--     dark = "mocha",
				-- },
				transparent_background = true, -- disables setting the background color.
				-- Make floating-window borders/titles transparent too (NormalFloat,
				-- FloatBorder, FloatTitle) — fixes the dark rectangles around pickers.
				float = { transparent = true, solid = false },
				show_end_of_buffer = false, -- shows the '~' characters after the end of buffers
				term_colors = false, -- sets terminal colors (e.g. `g:terminal_color_0`)
				dim_inactive = {
					enabled = false, -- dims the background color of inactive window
					shade = "dark",
					percentage = 0.15, -- percentage of the shade to apply to the inactive window
				},
				no_italic = false, -- Force no italic
				no_bold = false, -- Force no bold
				no_underline = false, -- Force no underline
				styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
					comments = { "italic" }, -- Change the style of comments
					conditionals = { "italic" },
					loops = {},
					functions = {},
					keywords = {},
					strings = {},
					variables = {},
					numbers = {},
					booleans = {},
					properties = {},
					types = {},
					operators = {},
					-- miscs = {}, -- Uncomment to turn off hard-coded styles
				},
				color_overrides = {},
				custom_highlights = function(colors)
					return {
						NormalFloat = { bg = colors.none },
						-- Picker colors come from catppuccin's `snacks` integration below;
						-- transparency is inherited from NormalFloat.
						-- The directory prefix defaults to NonText (too dim); brighten it.
						SnacksPickerDir = { fg = colors.subtext0 },
						SnacksPickerPathHidden = { fg = colors.overlay1 },
					}
				end,
				default_integrations = true,
				integrations = {
					cmp = true,
					gitsigns = true,
					treesitter = true,
					mini = {
						enabled = true,
						indentscope_color = "",
					},
					snacks = { enabled = true },

					-- For more plugins integrations please scroll down (https://github.com/catppuccin/nvim#integrations)
				},
			})

			-- setup must be called before loading
			vim.cmd.colorscheme("catppuccin")
			-- colorscheme.lua (after vim.cmd.colorscheme("catppuccin"))
		end,
	},
}
-- return {
--     "navarasu/onedark.nvim",
--     priority = 1000, -- Ensure it loads first
--     config = function ()
--         require('onedark').setup {
--             style = 'dark',
--             transparent = true,
--             -- colors = {
--             --     red = '#e06c75',            -- redefine an existing color
--             --     orange = '#d19a66'
--             -- },
--             -- highlights = {
--             --     ["@variable"] = {fg = '$red'},
--             --     ["@punctuation.delimiter"] = {fg = '$orange'},
--             --     ["@punctuation.bracket"] = {fg = '$orange'},
--             -- }
--         }
--         require('onedark').load()
--     end
-- }
