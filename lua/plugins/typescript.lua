return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers.tsrs = vim.tbl_deep_extend("force", opts.servers.tsc, {
        mason = false,
        cmd = { "npx", "--yes", "--package=tsrs", "tsrs", "--lsp", "-stdio" },
        root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
      })
      opts.servers.tsc.enabled = false
    end,
  },
}
