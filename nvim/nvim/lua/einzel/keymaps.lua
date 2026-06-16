vim.keymap.set("i", "jj", "<Esc>")

vim.keymap.set("n", "<leader>j", function()
  vim.cmd("vsplit")
  vim.cmd("wincmd l")
  vim.cmd("terminal")
  vim.cmd("startinsert")
end, { desc = "Open terminal in right split" })

vim.keymap.set("n", "<leader>e", ":Neotree toggle left<CR>", { desc = "Toggle file explorer" })
vim.keymap.set("n", "<leader>o", ":Neotree focus<CR>", { desc = "Focus file explorer" })

vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>x", ":bd<CR>", { desc = "Close current buffer" })

vim.keymap.set("n", "<C-Left>", ":vertical resize -3<CR>")
vim.keymap.set("n", "<C-Right>", ":vertical resize +3<CR>")
vim.keymap.set("n", "<C-Up>", ":resize +3<CR>")
vim.keymap.set("n", "<C-Down>", ":resize -3<CR>")

vim.keymap.set("t", "jj", [[<C-\><C-n>]])


local telescope_builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", telescope_builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", telescope_builtin.live_grep, { desc = "Search text in project" })
vim.keymap.set("n", "<leader>fb", telescope_builtin.buffers, { desc = "Find open buffers" })
vim.keymap.set("n", "<leader>fh", telescope_builtin.help_tags, { desc = "Find help tags" })
