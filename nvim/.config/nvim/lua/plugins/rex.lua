return {
  {
    "baggiponte/rex-navigator.nvim",
    main = "rex-navigator",
    lazy = false,
    init = function()
      -- Rex 1.0 sets only REX_BLOCK. The CLI accepts a block ID for -s.
      if (vim.env.REX_SESSION or "") == "" and (vim.env.REX_BLOCK or "") ~= "" then
        vim.env.REX_SESSION = vim.env.REX_BLOCK
      end
    end,
    opts = {},
  },
  {
    "jeffrom/nvim-osc7577",
    lazy = false,
  },
}
