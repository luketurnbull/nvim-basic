# nvim-basic

Personal Neovim configuration based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim), organised into small feature modules and using Neovim's built-in `vim.pack` plugin manager.

## Requirements

- Neovim 0.12 or newer
- `git`, `make`, `unzip`, and `rg` (ripgrep)
- A terminal with a [Nerd Font](https://www.nerdfonts.com/) for icons
- Language-specific runtimes and tools for the languages you use

Run `:checkhealth config` to check the basic setup.

## Layout

```text
init.lua                       -- Startup order only
colors/static_noir.lua         -- Colourscheme
lua/config/
├── options.lua                -- Core options and leader keys
├── keymaps.lua                -- Global keymaps
├── autocmds.lua               -- General autocommands
├── diagnostics.lua            -- Diagnostic display
├── pack.lua                   -- vim.pack helper and build hooks
├── editing.lua                -- Editing plugins and mini modules
├── ui.lua                     -- UI, colours, icons, and statusline
├── git.lua                    -- Gitsigns and Git mappings
├── telescope.lua              -- Fuzzy finding and mappings
├── filetree.lua               -- Neo-tree
├── lsp/
│   ├── init.lua               -- LSP setup, Mason, and LSP mappings
│   └── servers.lua            -- Language-server configuration
├── formatting.lua             -- Conform
├── completion.lua             -- Blink and LuaSnip
├── treesitter.lua             -- Parsers, highlighting, and indentation
├── linting.lua                -- nvim-lint
├── dap.lua                    -- Debugging, adapters, and DAP mappings
├── rust.lua                   -- Rust LSP and Cargo-aware debugging
└── health.lua                 -- :checkhealth config
```

Feature-specific mappings live with their feature. `init.lua` explicitly controls load order.

## Plugin management

Plugins are installed from their `vim.pack.add` declarations when Neovim starts.

```vim
:lua vim.pack.update(nil, { offline = true })  " Inspect available updates
:lua vim.pack.update()                         " Fetch and review updates
```

See `:help vim.pack` for more details.

## Adding a language

LSP, DAP, formatting, and linting are separate concerns. Configure only the pieces you need.

### Language server (LSP)

1. Find the server name in [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig).
2. Add it to the returned table in `lua/config/lsp/servers.lua`:

   ```lua
   pyright = {},
   ```

   Add server-specific options in place of `{}` when needed.

3. Restart Neovim. The existing setup adds the server to Mason's `ensure_installed`, then calls `vim.lsp.config()` and `vim.lsp.enable()` for it.
4. Install any runtime required by that server. Use `:Mason` to inspect installation and `:checkhealth vim.lsp` to inspect attached clients.

See [Neovim's LSP documentation](https://neovim.io/doc/user/lsp.html) for server activation and configuration details.

### Debugger (DAP)

1. Find the adapter name in [mason-nvim-dap](https://github.com/jay-babu/mason-nvim-dap.nvim).
2. Add it to `ensure_installed` in `lua/config/dap.lua`. For example:

   ```lua
   ensure_installed = { 'python' },
   ```

   Adapter names are not always Mason package names; for example, `python` maps to `debugpy`.

3. Restart Neovim to install missing adapters. The empty `handlers` table enables mason-nvim-dap's default setup for supported adapters.
4. For a custom adapter or launch configuration, add a handler in `dap.lua` or configure `nvim-dap` directly. Language-specific plugins may also be useful.

See the [mason-nvim-dap configuration guide](https://github.com/jay-babu/mason-nvim-dap.nvim#configuration) and `:help dap.txt` for advanced setup.

### Rust / Cargo debugging

Rust uses [rustaceanvim](https://github.com/mrcjkb/rustaceanvim), which owns the `rust-analyzer` client instead of the generic server setup in `lsp/servers.lua`. Mason continues to install both `rust-analyzer` and `codelldb`.

After `rust-analyzer` has initialised in a Cargo project:

- Run `:RustLsp debuggables` to select, build, and debug a Cargo target without entering its executable path.
- Press `<F5>` to choose from the automatically loaded Cargo debug configurations and the original manual LLDB launch configurations.

### Other language tooling

- **Treesitter:** available parsers install automatically on `FileType`. The baseline parser list is in `treesitter.lua`.
- **Formatting:** add formatters to `formatters_by_ft` in `formatting.lua`; optionally enable format-on-save for the filetype there.
- **Linting:** add linters to `lint.linters_by_ft` in `linting.lua` and install the corresponding executables.
- **Extra Mason tools:** add them to the `vim.list_extend(ensure_installed, ...)` list in `lsp/init.lua`.

## Customisation

| Change | File |
| --- | --- |
| Editor options | `lua/config/options.lua` |
| Global mappings | `lua/config/keymaps.lua` |
| Diagnostics | `lua/config/diagnostics.lua` |
| Language servers | `lua/config/lsp/servers.lua` |
| Debuggers | `lua/config/dap.lua` |
| Rust LSP and Cargo debugging | `lua/config/rust.lua` |
| Formatters | `lua/config/formatting.lua` |
| Colours and statusline | `lua/config/ui.lua` |

For a new feature, create a module under `lua/config/` and add an explicit `require` to `init.lua`.
