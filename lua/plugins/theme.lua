return {
  {
    "Shatur/neovim-ayu",
    main = "ayu",
    lazy = false,
    priority = 1000,
    opts = {
      mirage = true,
      overrides = function()
        local colors = require("ayu.colors")

        return {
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
          LineNr = { fg = colors.fg_idle },
          LineNrAbove = { fg = colors.fg_idle },
          LineNrBelow = { fg = colors.fg_idle },
          CursorLineNr = { bold = true },
        }
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    init = function()
      vim.api.nvim_create_user_command("AyuLight", function()
        vim.cmd.colorscheme("ayu-light")
      end, { desc = "Use Ayu light mode" })
      vim.api.nvim_create_user_command("AyuDark", function()
        vim.cmd.colorscheme("ayu-mirage")
      end, { desc = "Use Ayu Mirage mode" })
    end,
    opts = {
      colorscheme = "ayu-mirage",
    },
  },
}
