return {
  "clangd",
  for_cat = "cpp",
  lsp = {
    cmd = {
      "clangd",
      "--compile-commands-dir=.",
      "--background-index",
      "--clang-tidy",
      "--header-insertion=iwyu",
      "--completion-style=detailed",
      "--function-arg-placeholders",
      "--fallback-style=llvm",
    },
    filetypes = {
      "cpp",
    },
    capabilities = {
      offsetEncoding = { "utf-16" },
    },
    init_options = {
      usePlaceholders = true,
      completeUnimported = true,
      clangdFileStatus = true,
    },
  },
}
