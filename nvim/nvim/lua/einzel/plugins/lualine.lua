return {
  "nvim-lualine/lualine.nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    local colors = {
      bg = "#101216",
      bg_dark = "#080a0d",
      bg_light = "#1a1d22",
      fg = "#d8dee9",
      white = "#eceff4",
      gray = "#6f7885",

      blue = "#88c0d0",
      cyan = "#8fbcbb",
      green = "#a3be8c",
      purple = "#b48ead",
      yellow = "#ebcb8b",
      red = "#bf616a",
    }

    local theme = {
      normal = {
        a = { bg = colors.blue, fg = colors.bg_dark, gui = "bold" },
        b = { bg = colors.bg_light, fg = colors.blue },
        c = { bg = colors.bg, fg = colors.fg },
      },

      insert = {
        a = { bg = colors.green, fg = colors.bg_dark, gui = "bold" },
        b = { bg = colors.bg_light, fg = colors.green },
        c = { bg = colors.bg, fg = colors.fg },
      },

      visual = {
        a = { bg = colors.purple, fg = colors.bg_dark, gui = "bold" },
        b = { bg = colors.bg_light, fg = colors.purple },
        c = { bg = colors.bg, fg = colors.fg },
      },

      replace = {
        a = { bg = colors.red, fg = colors.bg_dark, gui = "bold" },
        b = { bg = colors.bg_light, fg = colors.red },
        c = { bg = colors.bg, fg = colors.fg },
      },

      command = {
        a = { bg = colors.yellow, fg = colors.bg_dark, gui = "bold" },
        b = { bg = colors.bg_light, fg = colors.yellow },
        c = { bg = colors.bg, fg = colors.fg },
      },

      inactive = {
        a = { bg = colors.bg_dark, fg = colors.gray },
        b = { bg = colors.bg_dark, fg = colors.gray },
        c = { bg = colors.bg_dark, fg = colors.gray },
      },
    }

    require("lualine").setup({
     options = {
  theme = theme,
  globalstatus = true,
  icons_enabled = true,

  component_separators = {
    left = "",
    right = "",
  },

  section_separators = {
    left = "",
    right = "",
  },

  disabled_filetypes = {
    statusline = {
      "neo-tree",
    },
  },
},

      sections = {
        lualine_a = {
          {
            "mode",
            fmt = function(mode)
              return " " .. mode .. " "
            end,
          },
        },

        lualine_b = {
          {
            "branch",
            icon = "",
          },
          {
            "diff",
            symbols = {
              added = "+",
              modified = "~",
              removed = "-",
            },
          },
        },

        lualine_c = {
          {
            "filename",
            path = 1,
            symbols = {
              modified = " ●",
              readonly = " 🔒",
              unnamed = "[No Name]",
            },
          },
        },

        lualine_x = {
          {
            "diagnostics",
            sources = {
              "nvim_diagnostic",
            },
            symbols = {
              error = "E ",
              warn = "W ",
              info = "I ",
              hint = "H ",
            },
          },
          {
            "encoding",
          },
          {
            "filetype",
            colored = true,
          },
        },

        lualine_y = {
          "progress",
        },

        lualine_z = {
          {
            "location",
            fmt = function(location)
              return " " .. location .. " "
            end,
          },
        },
      },

      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = {
          {
            "filename",
            path = 1,
          },
        },
        lualine_x = {
          "location",
        },
        lualine_y = {},
        lualine_z = {},
      },
    })
  end,
}
