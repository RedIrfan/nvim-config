vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- move visual selection (like alt in vscode)
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("x", "<leader>p", '"_dP')

-- copy to system clipboard.
vim.keymap.set("n", "<leader>y", '"+y')
vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>Y", '"+y')

-- lsp
vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { desc = "language format" })

-- tabpage movements
vim.keymap.set("n", "<TAB>", "<cmd>+tabnext<CR>")
vim.keymap.set("n", "<S-TAB>", "<cmd>-tabnext<CR>")
vim.keymap.set("n", "<S-TAB>", "<cmd>-tabnext<CR>")
vim.keymap.set("n", "<leader>t", "<cmd>tabnew<CR>")
vim.keymap.set("n", "<leader>T", "<cmd>tabclose<CR>")
vim.keymap.set("n", "t<TAB>", "<cmd>tabmove+<CR>")
vim.keymap.set("n", "t<S-TAB>", "<cmd>tabmove-<CR>")

-- buffer
vim.keymap.set("n", "<M-b>", "<cmd>buffer #<CR>", {desc="go to first buffer (quick switch)"});

-- copy current directory path
vim.keymap.set("n", "<leader>yp", '<CMD>let @+ = trim(execute("pwd"))<CR>', { remap = true, buffer = true })

-- for netrw
vim.api.nvim_create_augroup("netrw", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = "netrw",
	pattern = "netrw",
	callback = function()
		vim.api.nvim_command("setlocal buftype=nofile")
		vim.api.nvim_command("setlocal bufhidden=wipe")
		vim.keymap.set("n", "e", "<RETURN>", { remap = true, silent = true, buffer = true })
		vim.keymap.set("n", "r", "-", { remap = true, silent = true, buffer = true })
		vim.keymap.set("n", "<C-j>", "mf j", { remap = true, silent = true, buffer = true })
		vim.keymap.set("n", "<C-k>", "mf k", { remap = true, silent = true, buffer = true })
	end,
})
