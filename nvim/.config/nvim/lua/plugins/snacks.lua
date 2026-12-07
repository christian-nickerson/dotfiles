return {
  "folke/snacks.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    input = { enabled = true },
    terminal = { enabled = true },
    picker = {
      enabled = true,
      win = {
        input = {
          keys = {
            ["<a-o>"] = { "opencode_send", mode = { "n", "i" } },
          },
        },
      },
      actions = {
        opencode_send = function(picker)
          local opencode = require("opencode")
          local selected = picker:selected({ fallback = true })
          local items = vim.tbl_map(function(item)
            if item.file then
              return opencode.format({ path = item.file, from = item.pos, to = item.end_pos })
            end
            return item.text
          end, selected)

          opencode.prompt(table.concat(items, ", ") .. " ")
        end,
      },
    },
  },
}
