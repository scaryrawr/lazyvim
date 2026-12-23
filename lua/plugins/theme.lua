return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      transparent_background = true,
    },
  },
  {
    "LazyVim/LazyVim",
    init = function()
      vim.api.nvim_create_user_command("CatppuccinLight", function()
        vim.cmd.colorscheme("catppuccin-latte")
      end, { desc = "Use Catppuccin Latte (light)" })
      vim.api.nvim_create_user_command("CatppuccinDark", function()
        vim.cmd.colorscheme("catppuccin-macchiato")
      end, { desc = "Use Catppuccin Macchiato (dark)" })
    end,
    opts = {
      colorscheme = "catppuccin-macchiato",
    },
  },
}
