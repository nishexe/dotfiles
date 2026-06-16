return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("bufferline").setup({
      options = {
        mode = "buffers",
        separator_style = { "", "" },
        show_buffer_close_icons = true,
        show_close_icon = false,
        diagnostics = "nvim_lsp",

        indicator = {
          style = "none",
        },

        offsets = {
          {
            filetype = "neo-tree",
            text = "File Explorer",
            highlight = "Directory",
            separator = true,
          },
        },
      },

      highlights = {
        fill = { bg = "#080a0d" },
        background = { bg = "#101216", fg = "#5f6875" },
        buffer_visible = { bg = "#101216", fg = "#7b8491" },

        buffer_selected = {
          bg = "#2e3440",
          fg = "#eceff4",
          bold = true,
          italic = false,
        },

        numbers = { bg = "#101216", fg = "#5f6875" },
        numbers_selected = { bg = "#2e3440", fg = "#88c0d0", bold = true },

        close_button = { bg = "#101216", fg = "#5f6875" },
        close_button_selected = { bg = "#2e3440", fg = "#bf616a" },

        separator = { bg = "#101216", fg = "#101216" },
        separator_visible = { bg = "#101216", fg = "#101216" },
        separator_selected = { bg = "#2e3440", fg = "#2e3440" },

        modified = { bg = "#101216", fg = "#ebcb8b" },
        modified_selected = { bg = "#2e3440", fg = "#ebcb8b" },

        duplicate_selected = {
          bg = "#2e3440",
          fg = "#eceff4",
          bold = true,
          italic = false,
        },

        pick_selected = {
          bg = "#2e3440",
          fg = "#88c0d0",
          bold = true,
        },
      },
    })
  end,
}
