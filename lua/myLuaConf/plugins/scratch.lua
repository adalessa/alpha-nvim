return {
  "scratch.nvim",
  for_cat = "general.extra",
  after = function()
    require("scratch").setup({})
  end,
  keys = {
    {
      "<leader>.",
      function()
        require("scratch").open()
      end,
    },
  },
}
