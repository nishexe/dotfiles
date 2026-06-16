vim.cmd([[
  highlight clear

  highlight Normal guibg=#14161a guifg=#d8dee9
  highlight NormalNC guibg=#14161a guifg=#c0c8d0
  highlight EndOfBuffer guibg=#14161a guifg=#14161a
  highlight SignColumn guibg=#14161a
  highlight LineNr guibg=#14161a guifg=#6f7885
  highlight CursorLineNr guibg=#14161a guifg=#d8dee9 gui=bold

  highlight WinSeparator guibg=#14161a guifg=#252a31
  highlight VertSplit guibg=#14161a guifg=#252a31

  highlight Comment guifg=#6f7885 gui=italic

  highlight String guifg=#a3be8c
  highlight Character guifg=#a3be8c

  highlight Number guifg=#b48ead
  highlight Boolean guifg=#b48ead
  highlight Constant guifg=#b48ead

  highlight Function guifg=#88c0d0
  highlight Identifier guifg=#d8dee9

  highlight Keyword guifg=#81a1c1
  highlight Statement guifg=#81a1c1
  highlight Conditional guifg=#81a1c1
  highlight Repeat guifg=#81a1c1
  highlight Operator guifg=#8fbcbb

  highlight Type guifg=#8fbcbb
  highlight StorageClass guifg=#8fbcbb
  highlight Structure guifg=#8fbcbb

  highlight PreProc guifg=#b48ead
  highlight Include guifg=#81a1c1

  highlight Visual guibg=#3b4252
  highlight Search guibg=#4c566a guifg=#eceff4
  highlight IncSearch guibg=#88c0d0 guifg=#14161a

  highlight CursorLine guibg=#1a1d22
  highlight CursorColumn guibg=#1a1d22

  highlight Pmenu guibg=#101216 guifg=#d8dee9
  highlight PmenuSel guibg=#3b4252 guifg=#eceff4
  highlight PmenuSbar guibg=#101216
  highlight PmenuThumb guibg=#4c566a

  highlight StatusLine guibg=#101216 guifg=#d8dee9
  highlight StatusLineNC guibg=#101216 guifg=#6f7885

  highlight MatchParen guibg=#3b4252 guifg=#eceff4 gui=bold

  highlight Error guifg=#bf616a
  highlight WarningMsg guifg=#ebcb8b
  highlight Todo guifg=#ebcb8b guibg=#14161a gui=bold
]])

-- Treesitter minimal Nord-like highlights
vim.api.nvim_set_hl(0, "@comment", { fg = "#616e88", italic = true })
vim.api.nvim_set_hl(0, "@keyword", { fg = "#81a1c1" })
vim.api.nvim_set_hl(0, "@keyword.function", { fg = "#81a1c1" })
vim.api.nvim_set_hl(0, "@conditional", { fg = "#81a1c1" })
vim.api.nvim_set_hl(0, "@repeat", { fg = "#81a1c1" })

vim.api.nvim_set_hl(0, "@string", { fg = "#a3be8c" })
vim.api.nvim_set_hl(0, "@number", { fg = "#b48ead" })
vim.api.nvim_set_hl(0, "@boolean", { fg = "#b48ead" })

vim.api.nvim_set_hl(0, "@function", { fg = "#88c0d0" })
vim.api.nvim_set_hl(0, "@function.call", { fg = "#88c0d0" })
vim.api.nvim_set_hl(0, "@method", { fg = "#88c0d0" })
vim.api.nvim_set_hl(0, "@method.call", { fg = "#88c0d0" })

vim.api.nvim_set_hl(0, "@type", { fg = "#8fbcbb" })
vim.api.nvim_set_hl(0, "@constructor", { fg = "#8fbcbb" })

vim.api.nvim_set_hl(0, "@variable", { fg = "#d8dee9" })
vim.api.nvim_set_hl(0, "@variable.builtin", { fg = "#81a1c1" })
vim.api.nvim_set_hl(0, "@property", { fg = "#d8dee9" })
vim.api.nvim_set_hl(0, "@field", { fg = "#d8dee9" })

vim.api.nvim_set_hl(0, "@operator", { fg = "#81a1c1" })
vim.api.nvim_set_hl(0, "@punctuation", { fg = "#d8dee9" })
vim.api.nvim_set_hl(0, "@tag", { fg = "#81a1c1" })
vim.api.nvim_set_hl(0, "@tag.attribute", { fg = "#8fbcbb" })
