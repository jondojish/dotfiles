require("config")
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
	pattern = "Bogiefile",
	callback = function()
		vim.opt.filetype = "yaml"
	end,
})
