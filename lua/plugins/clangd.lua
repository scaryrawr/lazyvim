return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- Nix compiler wrappers supply standard-library paths not recorded by CMake.
      -- Permit querying them without changing the compiler selected by each project.
      table.insert(opts.servers.clangd.cmd, "--query-driver=/nix/store/*-clang-wrapper-*/bin/clang++")
    end,
  },
}
