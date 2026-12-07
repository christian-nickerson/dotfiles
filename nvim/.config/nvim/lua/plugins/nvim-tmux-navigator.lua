return {
  {
    "christoomey/vim-tmux-navigator",
    lazy = false,
    enabled = vim.env.TMUX ~= nil and vim.env.TMUX ~= "",
  },
}
