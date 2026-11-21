require("myLuaConf.theme")

require("lze").load({
  { import = "myLuaConf.plugins.lualine" },
  { import = "myLuaConf.plugins.snacks" },
  { import = "myLuaConf.plugins.treesitter" },
  { import = "myLuaConf.plugins.completion" },
  { import = "myLuaConf.plugins.laravel" },
  { import = "myLuaConf.plugins.neotest" },
  { import = "myLuaConf.plugins.database" },
  { import = "myLuaConf.plugins.oil" },
  { import = "myLuaConf.plugins.gitsigns" },
  { import = "myLuaConf.plugins.which_key" },
  { import = "myLuaConf.plugins.trouble" },
  { import = "myLuaConf.plugins.harpoon" },
  { import = "myLuaConf.plugins.obsidian" },
  { import = "myLuaConf.plugins.scratch" },
  {
    "mini.surround",
    for_cat = "general.always",
    event = "DeferredUIEnter",
    after = function()
      require("mini.surround").setup()
    end,
  },
  {
    "undotree",
    for_cat = "general.extra",
    keys = {
      {
        "<leader>u",
        function()
          require("undotree").open()
        end,
        desc = "Undo Tree",
      },
    },
  },
  {
    "indent-blankline.nvim",
    for_cat = "general.extra",
    event = "DeferredUIEnter",
    after = function()
      require("ibl").setup()
    end,
  },
  {
    "vim-startuptime",
    for_cat = "general.extra",
    cmd = { "StartupTime" },
    before = function()
      vim.g.startuptime_event_width = 0
      vim.g.startuptime_tries = 10
      vim.g.startuptime_exe_path = nixCats.packageBinPath
    end,
  },
  {
    "fidget.nvim",
    for_cat = "general.extra",
    event = "DeferredUIEnter",
    after = function()
      require("fidget").setup({})
    end,
  },
  {
    "todo-comments.nvim",
    for_cat = "general.extra",
    event = "DeferredUIEnter",
    after = function()
      require("todo-comments").setup({})
    end,
  },
  {
    "vim-dispatch",
    for_cat = "general.extra",
    cmd = { "Dispatch", "Make", "Focus", "Start" },
  },
  {
    "vim-wakatime",
    for_cat = "general.extra",
    lazy = false,
  },
  {
    "nvim-colorizer.lua",
    for_cat = "general.extra",
    after = function()
      require("colorizer").setup({})
    end,
  },
  {
    "vim-easy-align",
    for_cat = "general.extra",
    keys = {
      {
        "<Enter>",
        "<Plug>(EasyAlign)",
        mode = "v",
      },
      {
        "ga",
        "<Plug>(EasyAlign)",
      },
    },
  },
})
