-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

local plugins = {
  require("einzel.plugins.neo-tree"),
  require("einzel.plugins.bufferline"),
  require("einzel.plugins.lualine"),
  require("einzel.plugins.telescope"),
  require("einzel.plugins.lsp"),
  require("einzel.plugins.cmp"),
  require("einzel.plugins.treesitter"),
}
for _, plugin in ipairs(require("einzel.plugins.mason")) do
  table.insert(plugins, plugin)
end

require("lazy").setup(plugins)
