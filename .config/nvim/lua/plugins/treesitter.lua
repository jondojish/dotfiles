return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")

		local parsers = {
			"c",
			"lua",
			"vim",
			"vimdoc",
			"query",
			"markdown",
			"markdown_inline",
			"javascript",
			"typescript",
			"python",
			"java",
		}

		ts.install(parsers)

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
			callback = function(args)
				local ft = args.match
				local lang = vim.treesitter.language.get_lang(ft) or ft

				-- vimtex owns latex highlighting/indent
				if lang == "latex" then
					return
				end

				-- auto-install: pull the parser for an opened filetype if available
				local installed = ts.get_installed("parsers")
				if not vim.tbl_contains(installed, lang) and vim.tbl_contains(ts.get_available(), lang) then
					ts.install(lang)
				end

				if not pcall(vim.treesitter.start) then
					return
				end
				-- treesitter-based indentation
				vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end,
}
