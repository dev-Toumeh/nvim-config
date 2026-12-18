# nvim-config

My Neovim configuration: [lazy.nvim](https://github.com/folke/lazy.nvim) plugins, LSP for
PHP, Go, Java, Python, Lua, Bash, YAML and CSS, debugging with nvim-dap, Telescope,
Catppuccin, and English/Arabic spell checking.

<p align="center">
  <img src="docs/screenshot.jpg" alt="Neovim editing this README" width="800">
</p>

## Installation

Requires **Neovim 0.11+** (it uses `vim.lsp.config` / `vim.lsp.enable`).

```sh
# 1. Back up any existing config
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null

# 2. Clone
git clone git@github.com:dev-Toumeh/nvim-config.git ~/.config/nvim

# 3. Optional: machine-specific settings (see below)
cp ~/.config/nvim/lua/config/local.example.lua ~/.config/nvim/lua/config/local.lua

# 4. Start Neovim. lazy.nvim installs itself and the plugins on first start,
#    and Mason installs the language servers.
nvim
```

Run `:checkhealth` afterwards to see what is still missing.

## Machine-specific settings

Personal paths stay out of git. Paths inside the config are built with
`vim.fn.stdpath("config")` / `vim.fn.stdpath("data")`, and per-machine values live in
`lua/config/local.lua`, which is listed in `.gitignore`.

| Key | Used by | If missing |
|---|---|---|
| `compose_schema_paths` | yamlls: files/folders validated with the Docker Compose schema | Compose schema applies to `docker-compose*.yml` / `compose*.yml` files |
| `symfony_project` | Telescope find files: also ignores `src/` inside this project | Nothing extra is ignored |

`lua/config/machine.lua` loads the file and supplies those defaults, so Neovim also starts
without it.

## Dependencies

Debian package names where available:

```sh
sudo apt install git ripgrep fd-find nodejs npm unzip curl build-essential xclip
```

| What | Needs |
|---|---|
| Plugin install, Mason | `git`, `curl`, `unzip`, a C compiler (Treesitter parsers) |
| Telescope live grep / file search | `ripgrep`, `fd` |
| System clipboard (`clipboard=unnamedplus`) | `xclip` or `xsel` (X11), `wl-clipboard` (Wayland) |
| Many language servers, Markdown preview, PHP debugger | `node`, `npm` |
| Formatters (none-ls) | Install the ones you use: `stylua`, `gofumpt`, `shfmt`, `php-cs-fixer`, `biome`, `tidy`, `prettier`, `djlint`, `black` |
| Java | `jdtls` from Mason and a JDK |
| AI completion | [Supermaven](https://supermaven.com) account (`:SupermavenUseFree` on first use) |
| Spell checking | `spell/` ships the Arabic dictionary and my English word list |

### PHP debugger (Xdebug)

The PHP adapter expects [vscode-php-debug](https://github.com/xdebug/vscode-php-debug)
built in `lua/utils/vscode-php-debug` (ignored by git):

```sh
git clone https://github.com/xdebug/vscode-php-debug.git ~/.config/nvim/lua/utils/vscode-php-debug
cd ~/.config/nvim/lua/utils/vscode-php-debug && npm install && npm run build
```

Xdebug must connect on port **9003**.

## Language servers

Enabled in `lua/plugins/lsp-config.lua`: `intelephense`, `phpactor`, `gopls`, `jdtls`,
`pyright`, `ruff`, `lua_ls`, `bashls`, `yamlls`, `cssls`, `cssmodules_ls`,
`css_variables`, `htmx`. Mason installs most of them automatically (see
`mason-lspconfig` → `ensure_installed`).

## Key bindings

The leader key is **Space**. Press it and wait to see all bindings in which-key.

### General

| Keys | Action |
|---|---|
| `Ctrl+s` / `Ctrl+q` | Save / close without saving |
| `<leader>fn` | New file |
| `Esc` | Clear search highlight |
| `P` | Paste from the system clipboard |
| `Ctrl+k` / `Ctrl+j` | Move line up / down |
| `Ctrl+y j` / `Ctrl+y k` | Empty line below / above |
| `Ctrl+y t` | New tab |
| `Ctrl+l` (insert) | Jump over a closing bracket or quote |
| `<` / `>` (visual) | Indent and keep the selection |
| `<leader>mp` | Toggle Markdown preview |
| `<leader><leader>i` / `<leader><leader>y` | Icon picker: insert / yank |

### Windows

| Keys | Action |
|---|---|
| `<leader>ws` / `<leader>wv` / `<leader>wc` | Split horizontal / vertical / close |
| `<leader>wH/J/K/L` | Move window left / down / up / right |
| `<leader>wh/j/k/l` | Resize |
| `<leader>w=` | Equalize sizes |
| `<leader>wr` / `<leader>wR` | Rotate windows |

### Search (Telescope)

| Keys | Action |
|---|---|
| `<leader>ff` | Files (hidden included, `.git`/`vendor`/`cache` ignored) |
| `<leader>fr` | Git files |
| `<leader>fo` | Recently opened files |
| `<leader>fb` | Open buffers |
| `<leader>fs` | Search in the current file |
| `<leader>fgg` | Live grep in the project |
| `<leader>fgc` | Live grep in CSS files, including ignored ones |
| `<leader>fm` | Functions in the current file (LSP) |
| `<leader>ft` | Tabs |
| `<leader>fdd` / `<leader>fdc` | File browser: project / current file's folder |
| `<leader>fu` / `<leader>fc` | Git status / commits of the current file |
| `<leader>fh` | Help tags |
| `<leader>fl` | Resume the last search |

### Code (LSP)

| Keys | Action |
|---|---|
| `gd` | Go to definition |
| `gr` / `gi` | References / implementations |
| `F` | Show diagnostic under the cursor |
| `<leader><leader>n` | Rename symbol |
| `<leader><leader>a` | Code actions |
| `<leader><leader>f` | Format the file |
| `Ctrl+Space` | Open completion menu |
| `Tab` / `Ctrl+]` | Accept / clear the Supermaven suggestion |

### Git (gitsigns, fugitive)

| Keys | Action |
|---|---|
| `]c` / `[c`, `yj` / `yk` | Next / previous hunk |
| `<leader>hs` / `<leader>hr` | Stage / reset hunk (also on a visual selection) |
| `<leader>hS` / `<leader>hR` | Stage / reset the whole file |
| `<leader>hu` | Undo the last stage |
| `<leader>hp` | Preview hunk |
| `<leader>hb` | Blame the current line |
| `<leader>hd` / `<leader>hD` | Diff against the index / last commit |
| `<leader>tb` / `<leader>td` | Toggle line blame / deleted lines |
| `ih` | Select hunk (text object) |

### Debugging (nvim-dap)

| Keys | Action |
|---|---|
| `<space>b` | Toggle breakpoint |
| `F1` | Start / continue |
| `F2` / `F3` / `F4` | Step into / over / out |
| `F5` | Step back |
| `<space>gb` | Run to cursor |

### Spelling and toggles

| Keys | Action |
|---|---|
| `<leader>zl` / `<leader>zf` | List corrections / use the first one |
| `<leader>zj` / `<leader>zk` | Next / previous spelling error |
| `<leader>za` | Add word to the dictionary |
| `<leader>ts` | Spell checking |
| `<leader>tn` | Relative line numbers |
| `<leader>tw` | Line wrap |
| `<leader>th` | Hidden characters |
| `<leader>tc` | Cursor line |
| `<leader>tl` | Sign column |

## Structure

```
init.lua                    settings → lazy.nvim → key maps
lua/config/settings.lua     options and editor key maps
lua/config/keymaps.lua      LSP, debugger and editing key maps
lua/config/machine.lua      loads lua/config/local.lua with defaults
lua/plugins/*.lua           one file per plugin (lazy.nvim specs)
lua/utils/                  helper functions
spell/                      Arabic dictionary and personal word list
```

## ToDo

- add none-ls XML server
- check how can you manage the twig format
