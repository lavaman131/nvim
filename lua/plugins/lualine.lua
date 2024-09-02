return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons", "AndreM222/copilot-lualine" },
  config = function()
    local catppuccin_theme = require("catppuccin.utils.lualine")("mocha")
    local palette = require("catppuccin.palettes").get_palette("mocha")

    require("lualine").setup({
      options = {
        theme = catppuccin_theme,
        component_separators = "",
        section_separators = { left = "", right = "" },
      },
      sections = {
        lualine_a = { { "mode", separator = { left = "", right = "" }, right_padding = 2 } },
        lualine_b = { "filename", "branch" },
        lualine_c = {
          "%=", --[[ add your center components here in place of this comment ]]
        },
        lualine_x = {
          {
            "copilot",
            show_colors = true,
            show_loading = true,
            symbols = {
              status = {
                hl = {
                  enabled = palette.green,
                  sleep = palette.blue,
                  disabled = nil,
                  warning = palette.yellow,
                  unknown = palette.red,
                },
              },
              spinners = require("copilot-lualine.spinners").dots,
              spinner_color = palette.sapphire,
            },
          },
        },
        lualine_y = {
          { "filetype", separator = { left = "" }, left_padding = 2 },
          { "progress", separator = { right = "" }, right_padding = 2 },
        },
        lualine_z = {
          { "location", separator = { right = "" }, left_padding = 2 },
        },
      },
      inactive_sections = {
        lualine_a = { "filename" },
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = { "location" },
      },
      tabline = {},
      extensions = {},
    })
  end,
}
