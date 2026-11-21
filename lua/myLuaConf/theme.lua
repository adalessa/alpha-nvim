local colorschemeName = nixCats("colorscheme") or "default"

local ok, matugen = pcall(require, "matugen")
if not ok then
  vim.cmd.colorscheme(colorschemeName)
  return
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  "sigusr1",
  vim.schedule_wrap(function()
    package.loaded["matugen"] = nil
    require("matugen").setup()
    require("lualine").setup()
  end)
)
matugen.setup()
