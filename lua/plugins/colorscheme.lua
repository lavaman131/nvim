return {
  "catppuccin/nvim",
  name = "catppuccin",
  tag = "v1.10.0",
  lazy = false, -- load immediately (so colorscheme is available early)
  priority = 1000, -- ensure it loads before other UI plugins
  opts = {
    auto_integrations = true,
  },
  config = function(_, opts)
    require("catppuccin").setup(opts)
    vim.cmd.colorscheme("catppuccin")
  end,
}
