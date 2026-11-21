-- PHP servers are configured directly with the Neovim 0.11+ API because they
-- are not part of nvim-lspconfig.
if not nixCats("php") then
  return
end

vim.lsp.config["phpantom"] = {
  cmd = { "phpantom-lsp" },
  filetypes = { "php" },
  root_markers = { "composer.json", ".git" },
  on_attach = require("myLuaConf.LSPs.on_attach"),
}
vim.lsp.enable("phpantom")

vim.lsp.config["laravel_lsp"] = {
  cmd = { "laravel-lsp" },
  filetypes = { "php", "blade" },
  root_markers = { "artisan" },
  on_attach = require("myLuaConf.LSPs.on_attach"),
}
vim.lsp.enable("laravel_lsp")
