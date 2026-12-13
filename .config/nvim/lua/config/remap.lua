vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
--
-- Remap J and K in visual mode to move selection up and down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { noremap = true, silent = true })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>v", ":vsplit<CR>", { desc = "Split Window Vert", noremap = true, silent = true })
vim.keymap.set("n", "<leader>V", ":split<CR>", { desc = "Split Window Horiz", noremap = true, silent = true })
-- Key mappings to switch between splits using leader key
vim.keymap.set("n", "<leader>h", "<C-w>h", { desc = "Switch to left split", noremap = true, silent = true })
vim.keymap.set("n", "<leader>j", "<C-w>j", { desc = "Switch to down split", noremap = true, silent = true })
vim.keymap.set("n", "<leader>k", "<C-w>k", { desc = "Switch to up split", noremap = true, silent = true })
vim.keymap.set("n", "<leader>l", "<C-w>l", { desc = "Switch to right split", noremap = true, silent = true })

-- Resize splits with leader + SHIFT + H/J/K/L
vim.keymap.set("n", "<leader>H", ":vertical resize -2<CR>", { silent = true })
vim.keymap.set("n", "<leader>L", ":vertical resize +2<CR>", { silent = true })
vim.keymap.set("n", "<leader>K", ":resize +2<CR>", { silent = true })
vim.keymap.set("n", "<leader>J", ":resize -2<CR>", { silent = true })
vim.keymap.set("n", "<leader>=", "<C-w>=", { desc = "Even out split sizes", noremap = true, silent = true })

-- don't yank when pasting in a selction, or when deleting
vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete without yanking" })

-- yank to clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to clipboard" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Yank line to clipboard" })

-- don't move cursor to end of line when concatenating lines
vim.keymap.set("n", "J", "mzJ`z")

-- center screen
vim.keymap.set("n", "<C-j>", "<C-d>zz")
vim.keymap.set("n", "<C-k>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- reload lsp
vim.keymap.set("n", "<leader>zig", "<cmd>LspRestart<cr>", { desc = "Restart LSP" })

-- change all occorunces of current word in file
vim.keymap.set(
	"n",
	"<leader>ra",
	[[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
	{ desc = "Replace all occurences of word in file" }
)

-- command completion with arrow keys and enter to select
vim.api.nvim_set_keymap("c", "<Up>", "<C-p>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("c", "<Down>", "<C-n>", { noremap = true, silent = true })

-- disable command window
vim.api.nvim_set_keymap("n", "q:", "<Nop>", { noremap = true, silent = true })

-- stay in indent mode after indent
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

vim.keymap.set("n", "<leader>yfr", function()
	local rel = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
	vim.fn.setreg("+", rel)
	vim.notify("Yanked (relative): " .. rel)
end, { desc = "Yank relative file path" })

vim.keymap.set("n", "<leader>yfa", function()
	local abs = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":p")
	vim.fn.setreg("+", abs)
	vim.notify("Yanked (absolute): " .. abs)
end, { desc = "Yank absolute file path" })
