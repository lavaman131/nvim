local FILE_IGNORE_PATTERNS = {
  "%.git",
  "node_modules",
  "target",
  "build",
  "dist",
  "%.venv",
  "__pycache__",
  ".*%.(pyc|o|class|dll|exe|so|a|lib|dylib|DS_Store)$",
}

return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    -- enable finding hidden/dot files
    {
      "<leader><leader>",
      LazyVim.pick(
        "files",
        { hidden = true, no_ignore = true, respect_gitignore = false, file_ignore_patterns = FILE_IGNORE_PATTERNS }
      ),
      desc = "Find Files (Root Dir)",
    },
    {
      "<leader>ff",
      LazyVim.pick({
        "files",
        hidden = true,
        no_ignore = true,
        respect_gitignore = false,
        file_ignore_patterns = FILE_IGNORE_PATTERNS,
      }),
      desc = "Find Files (Root Dir)",
    },
    {
      "<leader>fF",

      LazyVim.pick({
        "files",
        root = false,
        hidden = true,
        no_ignore = true,
        respect_gitignore = false,
        file_ignore_patterns = FILE_IGNORE_PATTERNS,
      }),
      desc = "Find Files (cwd)",
    },
  },
}
