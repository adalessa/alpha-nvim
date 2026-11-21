return {
  "lualine.nvim",
  for_cat = "general.always",
  lazy = false,
  after = function(plugin)
    require("lualine").setup({
      icons_enabled = true,
      theme = "auto",
    })
  end,
}
