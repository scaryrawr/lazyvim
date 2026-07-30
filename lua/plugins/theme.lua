return {
  {
    "Shatur/neovim-ayu",
    main = "ayu",
    lazy = false,
    priority = 1000,
    opts = {
      mirage = true,
      overrides = {
        Normal = { bg = "None" },
        NormalNC = { bg = "None" },
        NormalFloat = { bg = "None" },
        ColorColumn = { bg = "None" },
        SignColumn = { bg = "None" },
        Folded = { bg = "None" },
        FoldColumn = { bg = "None" },
        CursorLine = { bg = "None" },
        CursorColumn = { bg = "None" },
        WinSeparator = { bg = "None" },
      },
    },
  },
  {
    "LazyVim/LazyVim",
    init = function()
      vim.api.nvim_create_user_command("AyuLight", function()
        vim.o.background = "light"
        vim.cmd.colorscheme("ayu")
      end, { desc = "Use Ayu light mode" })
      vim.api.nvim_create_user_command("AyuDark", function()
        vim.o.background = "dark"
        vim.cmd.colorscheme("ayu")
      end, { desc = "Use Ayu Mirage mode" })
    end,
    opts = {
      colorscheme = "ayu",
    },
  },
}
