vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.linebreak = true

vim.opt.scrolloff = 10

vim.keymap.set('i', 'jj', '<Esc>')
vim.opt.mouse = 'a'
vim.opt.ignorecase = true
vim.g.mapleader = " "
vim.opt.inccommand = 'split'
vim.opt.clipboard = 'unnamedplus'
vim.keymap.set("n", "<leader>j", function()
    vim.cmd("vsplit")
    vim.cmd("wincmd l")
    vim.cmd("terminal")
    vim.cmd("startinsert")
end, { desc = "Open terminal in right split" })

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank()
	end,
})
vim.opt.termguicolors = true
vim.cmd([[
    highlight Normal guibg=#000000 ctermbg=0
    highlight NormalNC guibg=#000000 ctermbg=0
    highlight EndOfBuffer guibg=#000000 ctermbg=0
    highlight SignColumn guibg=#000000 ctermbg=0
    highlight VertSplit guibg=#000000 ctermbg=0
]])
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)
vim.keymap.set("n", "<C-Left>",  ":vertical resize -3<CR>")
vim.keymap.set("n", "<C-Right>", ":vertical resize +3<CR>")
vim.keymap.set("n", "<C-Up>",    ":resize +3<CR>")
vim.keymap.set("n", "<C-Down>",  ":resize -3<CR>")

vim.keymap.set("t", "jj", [[<C-\><C-n>]])
