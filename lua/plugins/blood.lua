return {
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      vim.filetype.add({
        extension = { blood = "blood" },
      })
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "blood",
        callback = function()
          vim.bo.commentstring = "// %s"
        end,
      })
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").blood = {
            install_info = {
              url = "https://github.com/anomalyco/tree-sitter-blood",
              revision = "53868306130cb4039580b2d12bf9d57684f93ab8",
              queries = "queries",
            },
          }
        end,
      })
    end,
    opts = {
      ensure_installed = { "blood" },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      local blood = vim.fn.exepath("blood")
      if blood == "" then
        blood = vim.fn.expand("~/.blood/bin/blood")
      end
      opts.servers.blood = {
        enabled = vim.fn.executable(blood) == 1,
        mason = false,
        cmd = { blood, "lsp" },
        filetypes = { "blood" },
        root_markers = { "workspace.blood", "package.blood", ".git" },
      }
    end,
  },
}
