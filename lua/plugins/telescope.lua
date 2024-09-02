return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local builtin = require("telescope.builtin")
    vim.keymap.set("n", "<leader><leader>", builtin.find_files, {
      cwd = false,
      hidden = true,
      no_ignore = false,
      desc = "Find Files (Root Dir)",
    })
    vim.keymap.set("n", "<leader>ff", builtin.find_files, {
      cwd = false,
      hidden = true,
      no_ignore = false,
      desc = "Find Files (Root Dir)",
    })
    vim.keymap.set("n", "fF", builtin.find_files, {
      cwd = true,
      hidden = true,
      no_ignore = false,
      desc = "Find Files (cwd)",
    })
  end,
}
