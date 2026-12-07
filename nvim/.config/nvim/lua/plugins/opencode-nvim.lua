return {
  "NickvanDyke/opencode.nvim",
  dependencies = {
    "folke/snacks.nvim",
  },
  config = function()
    local opencode_cmd = "opencode"

    ---@type snacks.terminal.Opts
    local terminal_opts = {
      win = {
        position = "float",
        enter = true,
        border = "rounded",
      },
    }

    vim.g.opencode_terminal_opts = terminal_opts

    ---@type opencode.Opts
    vim.g.opencode_opts = {
      server = {
        start = function()
          require("snacks.terminal").open(opencode_cmd, terminal_opts)
        end,
      },
    }

    vim.o.autoread = true
  end,
}
