return {
  "lua_ls",
  enabled = nixCats("lua") or nixCats("neonixdev") or false,
  lsp = {
    filetypes = { "lua" },
    settings = {
      Lua = {
        codeLens = { enable = false },
        hint = { enable = true, semicolon = "Disable" },
        runtime = { version = "LuaJIT" },
        formatters = {
          ignoreComments = true,
        },
        completion = {
          callSnippet = "Replace",
        },
        signatureHelp = { enabled = true },
        diagnostics = {
          globals = { "nixCats", "vim", "dd", "bt", "tap", "Laravel", "Snacks" },
          disable = { "missing-fields" },
        },
        telemetry = { enabled = false },
      },
    },
  },
}
