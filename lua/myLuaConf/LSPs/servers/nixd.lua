local catUtils = require("nixCatsUtils")

return {
  "nixd",
  enabled = catUtils.isNixCats and (nixCats("nix") or nixCats("neonixdev")) or false,
  lsp = {
    filetypes = { "nix" },
    settings = {
      nixd = {
        -- nixd requires some configuration.
        -- we passed this in via the `extra` table in our packageDefinitions.
        -- https://github.com/nix-community/nixd/blob/main/nixd/docs/configuration.md
        nixpkgs = {
          expr = nixCats.extra("nixdExtras.nixpkgs") or [[import <nixpkgs> {}]],
        },
        options = {
          nixos = {
            expr = nixCats.extra("nixdExtras.nixos_options"),
          },
          ["home-manager"] = {
            expr = nixCats.extra("nixdExtras.home_manager_options"),
          },
        },
        formatting = {
          command = { "nixfmt" },
        },
        diagnostic = {
          suppress = {
            "sema-escaping-with",
          },
        },
      },
    },
  },
}
