-- Define before requiring modules that may use it at load time.
_G.tap = function(value, fn)
  fn(value)
  return value
end

require("myLuaConf.globals")
require("myLuaConf.opts_and_keys")
require("myLuaConf.autocmd")

-- Register an extra lze handler with the spec field 'for_cat'
-- that makes enabling a spec for a category easier.
require("lze").register_handlers(require("nixCatsUtils.lzUtils").for_cat)

-- Register the lzextras handler that sets up LSP servers on the correct filetypes.
require("lze").register_handlers(require("lzextras").lsp)

require("myLuaConf.plugins")
require("myLuaConf.LSPs")
require("myLuaConf.diagnostic")
require("myLuaConf.replace")

if nixCats("debug") then
  require("myLuaConf.debug")
end

if nixCats("format") then
  require("myLuaConf.format")
end

require("myLuaConf.integrations.godot")
require("myLuaConf.integrations.graphql")
require("myLuaConf.integrations.makefile")
