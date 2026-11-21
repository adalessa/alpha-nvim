local catUtils = require("nixCatsUtils")
if catUtils.isNixCats and nixCats("lspDebugMode") then
  vim.lsp.log.set_level("debug")
end

-- NOTE: This file uses the lzextras.lsp handler.
-- This is a slightly more performant fallback function for when you don't
-- provide a filetype to trigger on yourself: nixCats gives us the paths,
-- which is faster than searching the rtp.
local old_ft_fallback = require("lze").h.lsp.get_ft_fallback()
require("lze").h.lsp.set_ft_fallback(function(name)
  local lspcfg = nixCats.pawsible({ "allPlugins", "opt", "nvim-lspconfig" })
    or nixCats.pawsible({ "allPlugins", "start", "nvim-lspconfig" })
  if lspcfg then
    local ok, cfg = pcall(dofile, lspcfg .. "/lsp/" .. name .. ".lua")
    if not ok then
      ok, cfg = pcall(dofile, lspcfg .. "/lua/lspconfig/configs/" .. name .. ".lua")
    end
    return (ok and cfg or {}).filetypes or {}
  else
    return old_ft_fallback(name)
  end
end)

require("lze").load({
  {
    "nvim-lspconfig",
    for_cat = "general.always",
    on_require = { "lspconfig" },
    -- define a function for lsp, and it will run for all specs with
    -- type(plugin.lsp) == table when their filetype trigger loads them
    lsp = function(plugin)
      vim.lsp.config(plugin.name, plugin.lsp or {})
      vim.lsp.enable(plugin.name)
    end,
    before = function()
      vim.lsp.config("*", {
        on_attach = require("myLuaConf.LSPs.on_attach"),
      })
    end,
  },
  {
    -- lazydev makes your lsp way better in your config without extra lsp configuration
    "lazydev.nvim",
    for_cat = "neonixdev",
    cmd = { "LazyDev" },
    ft = "lua",
    after = function()
      require("lazydev").setup({
        library = {
          { words = { "nixCats" }, path = (nixCats.nixCatsPath or "") .. "/lua" },
          { path = "${3rd}/luv/library", words = { "vim%.uv" } },
          { path = "${3rd}/love2d/library", words = { "love" } },
          { path = nixCats.vimPackDir .. "/pack/myNeovimPackages/start/plenary.nvim", words = { "describe" } },
          { path = nixCats.vimPackDir .. "/pack/myNeovimPackages/start/nvim-nio", words = { "nio" } },
          { path = nixCats.vimPackDir .. "/pack/myNeovimPackages/opt/neotest", words = { "neotest" } },
          { path = nixCats.vimPackDir .. "/pack/myNeovimPackages/opt/snacks.nvim", words = { "Snacks" } },
        },
      })
    end,
  },
  { import = "myLuaConf.LSPs.servers.lua_ls" },
  { import = "myLuaConf.LSPs.servers.nixd" },
  { import = "myLuaConf.LSPs.servers.gopls" },
  { import = "myLuaConf.LSPs.servers.golangci_lint_ls" },
  { import = "myLuaConf.LSPs.servers.tailwindcss" },
  { import = "myLuaConf.LSPs.servers.clangd" },
  { import = "myLuaConf.LSPs.servers.gdscript" },
  { import = "myLuaConf.LSPs.servers.rust_analyzer" },
})

if nixCats("vue") then
  require("myLuaConf.LSPs.vue")
end

require("myLuaConf.LSPs.php")
