-- Patterns excluded from file pickers (mirrors the old telescope `fd` command).
local ignored = {
	".git",
	"venv",
	"build",
	"target",
	"dist",
	"bin",
}

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = function()
		return {
			scope = {
				-- your scope configuration comes here
				-- or leave it empty to use the default settings
				-- refer to the configuration section below
			},
			-- Disable heavy features (treesitter, LSP, etc.) for very large files.
			bigfile = { enabled = true },
			-- Indent guides + scope (replaces indent-blankline.nvim). No animation.
			indent = { enabled = true, animate = { enabled = false } },
			-- Notification toasts (replaces nvim-notify as noice's backend).
			notifier = {
				enabled = true,
				timeout = 5000,
				level = vim.log.levels.INFO,
				icons = {
					error = "",
					warn = "",
					info = "",
					debug = "",
					trace = "✎",
				},
			},
			-- File explorer (replaces nvim-tree.lua). `replace_netrw` disables netrw.
			explorer = { enabled = true, replace_netrw = true },
			picker = {
				enabled = true,
				-- Override `vim.ui.select` (replaces telescope-ui-select).
				ui_select = true,
				-- Telescope-like window: prompt on top, preview on the right.
				-- `backdrop = false` removes the dark overlay behind the picker.
				layout = { preset = "default", layout = { backdrop = false } },
				-- Resolved on use so trouble.nvim isn't loaded at startup.
				actions = {
					trouble_open = function(...)
						return require("trouble.sources.snacks").actions.trouble_open.action(...)
					end,
				},
				win = {
					input = {
						keys = {
							["<C-j>"] = { "list_down", mode = { "i", "n" } },
							["<C-k>"] = { "list_up", mode = { "i", "n" } },
							["<C-q>"] = { "trouble_open", mode = { "i", "n" } },
							["q"] = { "close", mode = { "n" } },
						},
					},
					list = {
						keys = {
							["<C-j>"] = "list_down",
							["<C-k>"] = "list_up",
							["<C-q>"] = "trouble_open",
							["q"] = "close",
						},
					},
				},
				sources = {
					explorer = {
						hidden = true, -- show dotfiles (nvim-tree filters.dotfiles = false)
						exclude = { ".git", ".vscode", ".pytest_cache", "__pycache__", "node_modules" },
						jump = { close = true }, -- close on open (nvim-tree quit_on_open)
						-- width in columns; min_width must also be set or the sidebar
						-- preset's default (40) clamps it. Use a fraction (e.g. 0.2) for
						-- a % of screen width instead.
						layout = { preset = "sidebar", preview = false, layout = { width = 30, min_width = 30 } },
					},
				},
			},
		}
	end,
	keys = {
		{
			"<leader>gg",
			function()
				Snacks.lazygit.open()
			end,
			desc = "Lazygit",
		},
		{
			"<leader>f",
			function()
				Snacks.zen.zoom()
			end,
			desc = "Toggle window maximize",
		},
		{
			"<leader>n",
			function()
				Snacks.notifier.hide()
			end,
			desc = "(notify) Dismiss notifications",
		},
		{
			"<leader>N",
			function()
				Snacks.notifier.show_history()
			end,
			desc = "(notify) Show notification history",
		},
		{
			"<leader>pv",
			function()
				Snacks.explorer()
			end,
			desc = "Toggle File Tree",
		},
		{
			"<leader>pf",
			function()
				Snacks.picker.files({ hidden = true, exclude = ignored })
			end,
			desc = "Search files",
		},
		{
			"<leader>pr",
			function()
				Snacks.picker.recent()
			end,
			desc = "Search old files",
		},
		{
			"<leader>pc",
			function()
				Snacks.picker.files({
					cwd = vim.env.HOME .. "/.config/nvim",
					hidden = true,
					exclude = ignored,
					layout = { preview = false },
				})
			end,
			desc = "Config files",
		},
		{
			"<leader>pg",
			function()
				Snacks.picker.git_files()
			end,
			desc = "Search Git files",
		},
		{
			"<leader>ps",
			function()
				Snacks.picker.grep({
					-- <C-f> toggles between live grep and fuzzy-refining the results
					-- (parity with telescope's `to_fuzzy_refine`).
					win = {
						input = {
							keys = {
								["<C-f>"] = { "toggle_live", mode = { "i", "n" } },
							},
						},
					},
				})
			end,
			desc = "Live grep in project",
		},
		{
			"<leader>/",
			function()
				-- `lines` defaults to an ivy layout with `preview = "main"`; use the
				-- shared default layout with a real preview pane so it matches the
				-- other pickers.
				Snacks.picker.lines({ layout = { preset = "default", preview = true } })
			end,
			desc = "Grep in buffer",
		},
		{
			"<leader>?",
			function()
				-- Live regex grep (like <leader>ps) but scoped to the current file
				-- via ripgrep, so it stays fast on big buffers.
				local file = vim.api.nvim_buf_get_name(0)
				if file == "" then
					vim.notify("Current buffer has no file on disk", vim.log.levels.WARN)
					return
				end
				Snacks.picker.grep({
					dirs = { file },
					win = {
						input = {
							keys = {
								["<C-f>"] = { "toggle_live", mode = { "i", "n" } },
							},
						},
					},
				})
			end,
			desc = "Live grep in buffer",
		},
		{
			"<leader>pk",
			function()
				Snacks.picker.keymaps()
			end,
			desc = "Search keybinds",
		},
	},
}
