# AGENTS.md

Personal Neovim config: Lua in `lua/myLuaConf/`, packaged and dependency-managed by [nixCats](https://github.com/BirdeeHub/nixCats-nvim). It must also work when cloned as a plain Neovim config.

**Load the `alpha-nvim-maintenance` skill before changing plugins, LSPs, categories, or flake dependencies.** It contains the step-by-step workflow and category map.

## Commands

- `nix build .#nvim` then `./result/bin/nvim` — build/run (alias `vim`, Neovim nightly via overlay).
- `nix run` — build and launch in one step.
- `nix develop` — dev shell containing the built package.
- `nix fmt` — stylua (2 spaces, 120 cols) + nixfmt.
- `nix build .#checks.x86_64-linux.formatting --no-link` — formatting gate.
- `nix build .#checks.x86_64-linux.startup --no-link` — builds Neovim and runs `nvim --headless '+qa'`. This is the regression test.

There is no test suite or CI beyond the flake `checks`.

## How it is wired

- `init.lua` calls `nixCatsUtils.setup({ non_nix_value = true })`, then `require("myLuaConf")`.
- `lua/myLuaConf/init.lua` is the orchestration point: globals, options/keymaps, autocommands, lze handler registration, plugins, LSPs, diagnostics, and integrations.
- Plugin manager is **lze**, not lazy.nvim. Specs use `for_cat`, `dep_of`, `on_plugin`, `event`, `cmd`, `ft`, `keys`, `load`, `before`/`after`.
- `plugins/init.lua` is now only the import list plus small specs. Larger specs live in `lua/myLuaConf/plugins/<name>.lua`.
- LSP servers live in `LSPs/servers/<server>.lua` and are imported by `LSPs/init.lua`. Servers outside nvim-lspconfig (`phpantom`, `laravel_lsp`) are configured directly in `LSPs/php.lua` with `vim.lsp.config`/`vim.lsp.enable`.
- `theme.lua` owns colorscheme/matugen; `globals.lua` owns `vim.g` resets; `integrations/{godot,graphql,makefile}.lua` own project-specific hooks.
- `lua/nixCatsUtils/` is a vendored copy of the nixCats luaUtils template. Do not edit it unless deliberately updating the template.
- `lua/myLuaConf/localPlugins/` holds local adapters (GraphQL picker, Behat adapter); both are now wired through integrations/neotest.

## Adding or changing a plugin (most common mistake)

A plugin needs to be declared in **both** layers:

1. `flake.nix` → `categoryDefinitions`: `startupPlugins` (loaded at startup), `optionalPlugins` (lze-managed), `lspsAndRuntimeDeps` (binaries/LSPs/formatters).
2. `flake.nix` → `packageDefinitions.nvim.categories`: enable the owning category. Currently enabled: `general`, `neonixdev`, `debug`, `testing`, `format`, `themer`, `cpp`, `rust`, `php`, `javascript`, `css`, `laravel`, `vue`; `go` and `python` are disabled.
3. A lze spec with a matching `for_cat`, e.g. `for_cat = "general.extra"`.

`nixCats("some.category")` returns the raw value (nil when unset), so always use truthiness. `lua` is not a category; `lua_ls` activates through `neonixdev`.

## Non-Nix mode

`nixCatsUtils.setup({ non_nix_value = true })` installs a mock `nixCats` that returns `true` for every category, so all `for_cat` specs load. Use `nixCatsUtils.isNixCats` / `getCatOrDefault` when behavior must differ. There is **no plugin bootstrap/installer** (no lazy.nvim), so non-Nix usage requires plugins to already be on the runtimepath.

## Conventions and gotchas

- Leader is `<Space>`, localleader is `\`.
- Use `vim.opt_local` / `vim.bo` in `ftplugin/*.lua`. `vim.o` changes the global default and leaks settings into later buffers.
- `for_cat` must match the exact category path: `general.extra` exists, `general.extras` does not.
- Global helpers: `_G.tap(value, fn)` returns `value` after running `fn`; `dd(...)` and `bt()` are Snacks debug helpers, and `vim.print = dd`.
- Colorscheme comes from `nixCats("colorscheme")` (currently `catppuccin-frappe`). If `matugen` is installed it takes over and reloads on `SIGUSR1`.
- `vim.g.no_plugin_maps`, `no_php_maps`, and `loaded_netrwPlugin` are set in `globals.lua`.
- `php-debug-adapter.nix` is built from the 1.40.0 VSIX; keep `version`, URL, and sha in sync.
- `phpantom` is pinned in `flake.nix`; newer versions require rustc 1.99 (not in the pinned nixpkgs).
- `pint` disables its own test suite (`doCheck = false`) because 0.87.0 snapshots fail under this nixpkgs.
- `wrapRc = true`: Lua changes require a rebuild when running under Nix. New Lua files must be `git add`ed first; Nix flakes ignore untracked files, so the build otherwise misses them.
