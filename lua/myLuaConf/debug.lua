local ok, dap = pcall(require, "dap")
if not ok then
  return
end

-- The packaged PHP debug adapter is a wrapper that launches the VS Code
-- adapter under node, so dap can execute it directly.
dap.adapters.php = {
  type = "executable",
  command = "php-debug-adapter",
}

dap.configurations.php = {
  {
    type = "php",
    request = "launch",
    name = "Listen for Xdebug",
    port = 9003,
    -- Adjust or remove when the project is not served from /app (e.g. Docker).
    pathMappings = {
      ["/app"] = "${workspaceFolder}",
    },
  },
}

pcall(function()
  require("dap-view").setup()
end)
