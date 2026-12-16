require("config")

-- For a bare terminal launch, read history after the first redraw. Neovim's
-- TUI starts the editor with --embed. Leave files and startup commands alone.
local argv = vim.v.argv
if (#argv == 1 or (#argv == 2 and argv[2] == "--embed")) and vim.o.shadafile == "" then
	vim.o.shadafile = "NONE"
	vim.api.nvim_create_autocmd("UIEnter", {
		once = true,
		callback = vim.schedule_wrap(function()
			vim.o.shadafile = ""
			vim.cmd("rshada!")
		end),
	})
end

vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
	pattern = "Bogiefile",
	callback = function()
		vim.opt.filetype = "yaml"
	end,
})
