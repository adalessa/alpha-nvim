return {
  "obsidian.nvim",
  for_cat = "general.extra",
  cmd = { "Obsidian" },
  keys = {
    { "<leader>ob", "<cmd> Obsidian<cr>", desc = "Obsidian" },
  },
  after = function()
    require("obsidian").setup({
      templates = {
        folder = "~/vaults/templates",
        date_format = "%Y-%m-%d-%a",
        time_format = "%H:%M",
      },
      workspaces = {
        {
          name = "personal",
          path = "~/vaults/personal",
        },
      },
      legacy_commands = false,
      pickers = { name = "snacks.pick" },
    })
  end,
}
