return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local function opencode_status()
      local ok, opencode = pcall(require, "opencode")
      if not ok or type(opencode.statusline) ~= "function" then
        return ""
      end
      return opencode.statusline()
    end

    require("lualine").setup({
      options = {
        theme = "dracula",
      },
      sections = {
        lualine_x = { opencode_status, "encoding", "fileformat", "filetype" },
      },
    })
  end,
}
