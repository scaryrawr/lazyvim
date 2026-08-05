return {
  {
    "folke/sidekick.nvim",
    opts = {
      nes = { enabled = false },
      cli = {
        tools = {
          copilot = {
            cmd = { "copilot" },
            url = "https://github.com/github/copilot-cli",
          },
          pi = {
            cmd = { "pi" },
            url = "https://github.com/badlogic/pi-mono/",
          },
          agency = {
            cmd = { "agency", "copilot", "--mcp", "workiq", "--mcp", "m365-copilot" },
          },
          hermes = {
            cmd = { "hermes" },
            url = "https://github.com/nousresearch/hermes-agent",
          },
        },
      },
    },
  },
}
