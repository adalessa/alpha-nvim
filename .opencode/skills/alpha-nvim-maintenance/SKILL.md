---
name: Alpha-Nvim Maintenance
description: Use when adding, updating, removing, or debugging a plugin, LSP server, formatter, keymap, category, or flake dependency in this alpha-nvim/nixCats Neovim configuration.
---

# Alpha-Nvim Maintenance

This repo has two layers that must agree:

1. `flake.nix` decides which plugins/binaries exist and which **categories** are enabled.
2. Lua decides which of those get loaded (lze specs) and how they are configured.

Changing one layer without the other is the most common failure.

## Commands

```sh
nix build .#nvim            # build the wrapped Neovim
./result/bin/nvim           # run it
nix run .                   # build + run
nix fmt                     # stylua + nixfmt
nix build .#checks.x86_64-linux.formatting --no-link
nix build .#checks.x86_64-linux.startup --no-link   # builds nvim, runs headless +qa
```

There is no test suite. The startup check is the regression test.

## Add a plugin

1. Pick the owning category (see map below).
2. In `flake.nix` → `categoryDefinitions`, add the package under the right section:
   - `startupPlugins` — must be loaded before `opt`/lze (rare).
   - `optionalPlugins` — normal choice; lze `packadd`s it.
   - `lspsAndRuntimeDeps` — binaries, LSPs, formatters.
3. Confirm the category is `true` in `packageDefinitions.nvim.categories`.
4. Create `lua/myLuaConf/plugins/<name>.lua` returning a lze spec with the **exact** category path:
   ```lua
   return {
     "plugin-name",
     for_cat = "general.extra",
     cmd = { "SomeCommand" },
     after = function()
       require("plugin").setup({})
     end,
   }
   ```
5. Import it in `lua/myLuaConf/plugins/init.lua` (`{ import = "myLuaConf.plugins.<name>" }`).
6. `git add` the new files (flakes ignore untracked files, so the build would miss them).
7. Run the formatting and startup checks.

## Add an LSP server

1. Add the binary to `lspsAndRuntimeDeps.<category>` in `flake.nix`.
2. Create `lua/myLuaConf/LSPs/servers/<server>.lua`:
   ```lua
   return {
     "server_name",
     for_cat = "go",
     lsp = { filetypes = { "go" } },
   }
   ```
3. Add its import to the `require("lze").load({...})` list in `lua/myLuaConf/LSPs/init.lua`.
4. Servers not in nvim-lspconfig use `vim.lsp.config` + `vim.lsp.enable` in `LSPs/php.lua`.

`nvim-lspconfig` installs the handler; never wire `vim.lsp.start` by hand.

## Add a formatter

`lua/myLuaConf/format.lua` holds `formatters_by_ft`; add the binary under `lspsAndRuntimeDeps.format.<category>` in `flake.nix` (for example `pint` for PHP, `blade-formatter` for Blade).

## Update dependencies

```sh
nix flake update
nix build .#nvim
nix build .#checks.x86_64-linux.startup --no-link
```

- Commit `flake.lock` with any pin changes in `flake.nix`.
- `phpantom` is pinned to a fixed revision: 0.11.1 requires rustc 1.99, which the current nixpkgs pin does not provide. Do not unpin it until the toolchain catches up.
- If an upstream package fails only its own test suite, override `doCheck = false` with a comment explaining why (see `pint` in `flake.nix`).

## Category map

| Category | Contents |
|---|---|
| `general.always` | lspconfig, lualine, gitsigns, mini.surround, harpoon2, snacks |
| `general.extra` | oil, which-key, trouble, obsidian, scratch, UI extras |
| `general.database` | vim-dadbod stack |
| `general.blink` | blink.cmp + LuaSnip |
| `general.treesitter` | nvim-treesitter + textobjects |
| `neonixdev` | nixd, lua_ls, lazydev |
| `debug` / `format` / `testing` | dap, conform, neotest |
| `laravel`, `php`, `vue` | PHP/Laravel stack |
| `cpp`, `rust`, `javascript`, `css` | language tooling |

`go` and `python` are currently disabled. `lua` is **not** a category; `lua_ls` activates through `neonixdev`.

## Hard rules

- `for_cat` must match a real path exactly. `general.extra` and `general.extras` are different; only `extra` exists.
- Use `vim.opt_local` / `vim.bo` in `ftplugin/*.lua`. `vim.o` leaks buffer settings globally.
- Do not edit `lua/nixCatsUtils/`; it is a vendored nixCats template.
- Lua is stylua-formatted: 2 spaces, 120 columns. Never hand-format around it.
- `wrapRc = true`, so Lua changes require a rebuild to take effect under Nix.
- Global helpers: `_G.tap(value, fn)` and `dd(...)`/`bt()` (Snacks debug; only after Snacks loads).
- `nixCats("x")` returns `nil` for unknown/disabled categories — use truthiness, not `== false`.

## Common mistakes

| Symptom | Cause |
|---|---|
| Plugin silently missing | Declared in flake but no lze spec, or `for_cat` path typo. |
| `packadd`/`require` fails | Spec exists but package not declared for the enabled category. |
| Plugin loads when category is off | Spec has no `for_cat`. |
| Works outside Nix, breaks in Nix | Local plugin shadowing a flake-declared package. |
| Indentation changes in unrelated buffers | `vim.o` in an ftplugin instead of `vim.opt_local`. |
