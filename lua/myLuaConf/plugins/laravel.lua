return {
  {
    "nui.nvim",
    dep_of = { "laravel.nvim" },
  },
  {
    -- optional local plugin, only loaded when the checkout exists
    "laravel_tenant",
    enabled = vim.fn.isdirectory(vim.fn.expand("~/code/plugins/laravel_tenant.nvim")) == 1,
    dep_of = { "laravel.nvim" },
    load = function()
      vim.opt.rtp:append(vim.fn.expand("~/code/plugins/laravel_tenant.nvim"))
    end,
  },
  {
    "laravel.nvim",
    for_cat = "laravel",
    event = {
      "BufEnter composer.json",
    },
    ft = { "php", "vue", "blade" },
    load = function(name)
      -- check if the local path for development exist
      local p = vim.fn.finddir("laravel.nvim", vim.fn.expand("~/code/plugins/"))
      if p == "" then
        vim.cmd.packadd(name)
        return
      end
      vim.opt.rtp:append(p)
    end,
    keys = {
      {
        "<leader>ll",
        function()
          Laravel.pickers.laravel()
        end,
        desc = "Laravel: Open Laravel Picker",
      },
      {
        "<leader>lu",
        function()
          Laravel.commands.run("hub")
        end,
        desc = "Laravel Artisan hub",
      },
      {
        "<c-g>",
        function()
          Laravel.commands.run("view:finder")
        end,
        desc = "Laravel: Open View Finder",
      },
      {
        "<leader>la",
        function()
          Laravel.pickers.artisan()
        end,
        desc = "Laravel: Open Artisan Picker",
      },
      {
        "<leader>lt",
        function()
          Laravel.commands.run("actions")
        end,
        desc = "Laravel: Open Actions Picker",
      },
      {
        "<leader>lr",
        function()
          Laravel.pickers.routes()
        end,
        desc = "Laravel: Open Routes Picker",
      },
      {
        "<leader>lh",
        function()
          Laravel.run("artisan docs")
        end,
        desc = "Laravel: Open Documentation",
      },
      {
        "<leader>lm",
        function()
          Laravel.pickers.make()
        end,
        desc = "Laravel: Open Make Picker",
      },
      {
        "<leader>lc",
        function()
          Laravel.pickers.commands()
        end,
        desc = "Laravel: Open Commands Picker",
      },
      {
        "<leader>lo",
        function()
          Laravel.pickers.resources()
        end,
        desc = "Laravel: Open Resources Picker",
      },
      {
        "<leader>lp",
        function()
          Laravel.commands.run("command_center")
        end,
        desc = "Laravel: Open Command Center",
      },
      {
        "<leader>ly",
        function()
          Laravel.extensions.tinker()
        end,
        desc = "Laravel: Tinker",
      },
      {
        "gf",
        function()
          local ok, res = pcall(function()
            if Laravel.app:isActive() and Laravel.app("gf").cursorOnResource() then
              return "<cmd>lua Laravel.commands.run('gf')<cr>"
            end
          end)
          if not ok or not res then
            return "gf"
          end
          return res
        end,
        expr = true,
        noremap = true,
      },
      {
        "<leader>hn",
        function()
          Laravel.extensions.tester.near()
        end,
        desc = "Laravel: Test Near",
      },
      {
        "<leader>hf",
        function()
          Laravel.extensions.tester.file()
        end,
        desc = "Laravel: Test File",
      },
      {
        "<leader>ha",
        function()
          Laravel.extensions.tester.all()
        end,
        desc = "Laravel: Test All",
      },
      {
        "<leader>hl",
        function()
          Laravel.extensions.tester.last()
        end,
        desc = "Laravel: Test Last",
      },
      {
        "<leader>hq",
        function()
          Laravel.extensions.tester.failed()
        end,
        desc = "Laravel: Test Last",
      },
    },
    after = function(plugin)
      require("laravel").setup({
        features = {
          pickers = {
            provider = "snacks",
          },
        },
        extensions = {
          completion = { enable = false },
        },
        user_commands = {
          composer = {
            quality = {
              cmd = { "quality" },
              desc = "Runs the quality script in composer.json",
            },
          },
        },
      })
    end,
  },
}
