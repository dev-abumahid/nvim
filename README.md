# Neovim config (lightweight, backend-focused)

A Neovim setup for TypeScript/JavaScript work (React, Next.js, Node, Tailwind
CSS, plus Prisma, SQL, Docker, YAML/JSON) meant to stay fast on a low-end
laptop with 8 GB RAM.
Neovim plus a language server usually uses a few hundred MB, much less than
VS Code.

- Plugin manager: [lazy.nvim](https://github.com/folke/lazy.nvim)
- Leader key: `Space`
- Theme: Nord (transparent background)

---

## Table of contents

1. [Requirements](#requirements)
2. [Install](#install)
3. [Layout](#layout)
4. [Plugins](#plugins)
5. [Key notation](#key-notation)
6. [Shortcuts](#shortcuts)
   - [Files and buffers](#files-and-buffers)
   - [Editing and movement](#editing-and-movement)
   - [Splits, windows, tabs](#splits-windows-tabs)
   - [Diagnostics and appearance](#diagnostics-and-appearance)
   - [Telescope (search)](#telescope-search)
   - [LSP (code intelligence)](#lsp-code-intelligence)
   - [Completion and snippets](#completion-and-snippets)
   - [Neo-tree (file explorer)](#neo-tree-file-explorer)
7. [Formatting and linting](#formatting-and-linting)
8. [Useful commands](#useful-commands)
9. [Ignored folders](#ignored-folders)
10. [Behavior notes](#behavior-notes)
11. [Low-end laptop tips](#low-end-laptop-tips)
12. [Troubleshooting](#troubleshooting)

---

## Requirements

| Tool | Why | Required? |
| --- | --- | --- |
| Neovim **0.12+** | The config uses `vim.lsp.config`/`vim.lsp.enable` and the new nvim-treesitter API | Yes |
| `git` | lazy.nvim clones plugins | Yes |
| `make`, `gcc` (or `cc`) | Builds `telescope-fzf-native` and LuaSnip regex support | Yes |
| [`ripgrep`](https://github.com/BurntSushi/ripgrep) (`rg`) | Telescope file search (`Space s f`) and text search (`Space s g`) | Yes |
| `node` + `npm` | Mason installs Node-based servers (ts_ls, tailwindcss, prettierd, …) | Yes |
| [`tree-sitter` CLI](https://github.com/tree-sitter/tree-sitter) **0.26.1+** | Compiles Treesitter parsers. Install it with your OS package manager (`pacman -S tree-sitter-cli`, `brew install tree-sitter-cli`) or `cargo install tree-sitter-cli`. Don't use npm | Recommended |
| A [Nerd Font](https://www.nerdfonts.com/) set in your terminal | Icons in the explorer, statusline, tabs, and completion | Recommended |
| `terraform` | `terraform fmt` on save for `.tf` files | Only for Terraform |

Ubuntu/Debian example:

```sh
sudo apt install git make gcc ripgrep unzip curl
# tree-sitter-cli: grab the binary from GitHub releases, or `cargo install tree-sitter-cli`
```

## Install

```sh
# Back up any existing config
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null

git clone <this-repo> ~/.config/nvim
nvim
```

On the first start lazy.nvim installs the plugins, Mason installs the language
servers and formatters, and (if `tree-sitter` is on your `PATH`) the parsers
are compiled. Wait for it to finish, then restart Neovim.

When updating from an older version of this config, run `:Lazy clean` once to
delete the plugins that were removed.

## Layout

```
init.lua                    -- loads core/*, bootstraps lazy.nvim, auto-save on InsertLeave
lua/core/options.lua        -- editor options
lua/core/keymaps.lua        -- global shortcuts
lua/core/snippets.lua       -- diagnostics look, yank highlight
lua/core/ignore.lua         -- folders hidden from the file tree and searches (node_modules, .next, dist, ...)
lua/plugins/*.lua           -- one file per plugin (or group)
lazy-lock.json              -- pinned plugin versions
.stylua.toml                -- Lua formatting rules for this config
```

## Plugins

| Plugin | Purpose |
| --- | --- |
| `lazy.nvim` | Plugin manager |
| `nord.nvim` | Color scheme |
| `neo-tree.nvim` (+ `nui.nvim`, `plenary.nvim`, `nvim-window-picker`) | File explorer |
| `bufferline.nvim` (+ `vim-bbye`) | Buffer tabs at the top; closing a buffer keeps the window layout |
| `lualine.nvim` | Statusline |
| `nvim-web-devicons` | File icons |
| `alpha-nvim` | Start screen |
| `nvim-treesitter` | Parsers for syntax highlighting and indentation |
| `telescope.nvim` (+ `telescope-fzf-native`, `telescope-ui-select`) | Fuzzy finder for files, text, symbols, and more |
| `nvim-lspconfig`, `mason.nvim`, `mason-lspconfig.nvim`, `mason-tool-installer.nvim` | Language servers and their auto-install |
| `fidget.nvim` | Small LSP progress indicator |
| `nvim-cmp` (+ `cmp-nvim-lsp`, `cmp-buffer`, `cmp-path`, `cmp_luasnip`) | Autocompletion |
| `LuaSnip` (+ `friendly-snippets`) | Snippets |
| `none-ls.nvim` | Formatters and linters through the LSP interface |
| `gitsigns.nvim` | Git change signs in the gutter |
| `vim-fugitive` | `:Git` commands |
| `Comment.nvim` | Toggle comments |
| `nvim-autopairs` | Auto-close brackets and quotes |
| `indent-blankline.nvim` | Indent guides |
| `todo-comments.nvim` | Highlights `TODO`, `FIXME`, `NOTE`, … |
| `vim-sleuth` | Detects the indentation of each file |
| `which-key.nvim` | Shows the possible next keys after you press `Space` |

### Removed (not needed for this setup)

| Removed | Reason |
| --- | --- |
| `image.nvim` | Image previews in the explorer. Needs ImageMagick and luarocks, wasn't configured, and costs a lot on a slow machine |
| `nvim-colorizer.lua` | Previews CSS color codes. Frontend-only, ran on every buffer, and is unmaintained |
| `vim-tmux-navigator` | `Ctrl+h/j/k/l` already move between splits through `core/keymaps.lua` |
| `vim-rhubarb` | Only added `:GBrowse` (open the file on GitHub) |
| `mason-null-ls.nvim` | Duplicated `mason-tool-installer`, which now installs the formatters |
| `none-ls-extras.nvim` | Only provided the Python (Ruff) formatters |
| Python tools (`pylsp`, `ruff`) | Python isn't used |
| `eslint_d` | Was installed but never used. It runs as a background Node daemon |
| `prettier` | Replaced by `prettierd` (same Prettier, much faster on save) |
| `lazydev` completion source | The plugin was never installed, so the source did nothing |

---

## Key notation

- `Space` is the leader key, so `Space s f` means press Space, then `s`, then `f`.
- `Ctrl+x` means hold Ctrl and press `x`.
- Leader sequences must be typed within **300 ms** (`timeoutlen=300`).
  After pressing `Space`, which-key shows a popup with the possible next keys.
- `Esc` returns to Normal mode. `v`, `V`, or `Ctrl+v` start Visual mode.

## Shortcuts

### Files and buffers

| Mode | Shortcut | Action |
| --- | --- | --- |
| Normal | `Ctrl+s` | Save the file (formats it first if a formatter is set up) |
| Normal | `Space s n` | Save **without** formatting |
| Normal | `Ctrl+q` | Quit the current window |
| Normal | `Tab` | Next buffer |
| Normal | `Shift+Tab` | Previous buffer |
| Normal | `Space x` | Close the current buffer (**discards unsaved changes**) |
| Normal | `Space b` | New empty buffer |
| Normal | `Space Space` | Pick an open buffer (Telescope) |

### Editing and movement

| Mode | Shortcut | Action |
| --- | --- | --- |
| Normal | `x` | Delete a character without overwriting the clipboard |
| Normal | `Ctrl+d` / `Ctrl+u` | Half-page down/up, keeping the cursor centered |
| Normal | `n` / `N` | Next/previous search match, centered |
| Normal | `Space l w` | Toggle line wrap |
| Visual | `<` / `>` | Indent left/right and keep the selection |
| Visual | `p` | Paste over the selection without losing the yanked text |
| Normal/Visual | `Ctrl+c`, `Ctrl+/`, or `Ctrl+_` | Toggle comment on the line or selection |
| Insert | `(`, `[`, `{`, `"`, `'` | Closing pair is added automatically |

### Splits, windows, tabs

| Mode | Shortcut | Action |
| --- | --- | --- |
| Normal | `Space v` | Vertical split |
| Normal | `Space h` | Horizontal split |
| Normal | `Space s e` | Make all splits equal size |
| Normal | `Space x s` | Close the current split |
| Normal | `Ctrl+h` / `Ctrl+j` / `Ctrl+k` / `Ctrl+l` | Move to the split left/down/up/right |
| Normal | `Up` / `Down` | Make the split shorter/taller |
| Normal | `Left` / `Right` | Make the split narrower/wider |
| Normal | `Space t o` | New tab page |
| Normal | `Space t x` | Close tab page |
| Normal | `Space t n` / `Space t p` | Next/previous tab page |

### Diagnostics and appearance

| Mode | Shortcut | Action |
| --- | --- | --- |
| Normal | `]d` / `[d` | Next/previous diagnostic (shows the message in a popup) |
| Normal | `Space d` | Show diagnostics under the cursor in a popup |
| Normal | `Space q` | Send diagnostics to the location list (`:lopen` to view) |
| Normal | `Space s d` | Search all diagnostics (Telescope) |
| Normal | `Space b g` | Toggle background transparency |

### Telescope (search)

Searches include hidden files, so `.env`, `.github/` and similar show up.
The folders listed in [Ignored folders](#ignored-folders) are skipped, plus
`prisma/migrations/`. `Space s .` (recent files) also leaves out files you
opened inside those folders, for example through `gd`.

| Mode | Shortcut | Action |
| --- | --- | --- |
| Normal | `Space s f` | Find files |
| Normal | `Space s g` | Live grep (search text in the project) |
| Normal | `Space s w` | Search the word under the cursor |
| Normal | `Space s /` | Live grep only in open files |
| Normal | `Space /` | Fuzzy search in the current file |
| Normal | `Space s .` | Recent files |
| Normal | `Space Space` | Open buffers |
| Normal | `Space s r` | Reopen the last search |
| Normal | `Space s d` | Diagnostics |
| Normal | `Space s k` | Keymaps (find any shortcut) |
| Normal | `Space s h` | Neovim help |
| Normal | `Space s s` | List all Telescope pickers |

Inside a Telescope prompt:

| Mode | Shortcut | Action |
| --- | --- | --- |
| Insert | `Ctrl+j` / `Ctrl+k` | Next/previous result |
| Insert | `Ctrl+l` or `Enter` | Open the result |
| Insert | `Ctrl+/` | Show all Telescope keys |
| Normal | `?` | Show all Telescope keys |
| Any | `Esc` (twice from Insert) | Close |

### LSP (code intelligence)

These work only after a language server attaches to the file.

| Mode | Shortcut | Action |
| --- | --- | --- |
| Normal | `gd` | Go to definition (`Ctrl+t` jumps back) |
| Normal | `gr` | List references |
| Normal | `gI` | Go to implementation |
| Normal | `gD` | Go to declaration |
| Normal | `K` | Hover documentation (Neovim default) |
| Normal | `Space D` | Go to type definition |
| Normal | `Space d s` | Symbols in this file |
| Normal | `Space w s` | Symbols in the workspace |
| Normal | `Space r n` | Rename the symbol everywhere |
| Normal/Visual | `Space c a` | Code actions (quick fixes, imports, …) |
| Normal | `Space t h` | Toggle inlay hints (if the server supports them) |

Language servers (installed automatically by Mason):

| Language | Server |
| --- | --- |
| TypeScript / JavaScript / React / Next.js | `ts_ls` |
| Tailwind CSS (class completion, hover, color preview) | `tailwindcss`. It starts only in projects with a `tailwind.config.*`, a `postcss.config.*`, or `tailwindcss` in `package.json` |
| CSS / SCSS | `cssls` |
| Prisma | `prismals` |
| HTML | `html` |
| JSON / YAML | `jsonls`, `yamlls` |
| SQL | `sqlls` |
| Docker | `dockerls` |
| Terraform | `terraformls` |
| Lua (this config) | `lua_ls` |

To add a language, add its server to the `servers` table in
`lua/plugins/lsp.lua` and its parser to the list in
`lua/plugins/treesitter.lua`. For example, `gopls = {}` and `'go'`.

**ESLint** is not set up, to save RAM. To get ESLint errors in the editor, add
`eslint = {},` to `servers`. It runs one extra Node process per project.

### Completion and snippets

| Mode | Shortcut | Action |
| --- | --- | --- |
| Insert | `Ctrl+n` / `Ctrl+p` | Next/previous suggestion |
| Insert | `Tab` / `Shift+Tab` | Next/previous suggestion, else jump between snippet fields, else a normal Tab |
| Insert | `Ctrl+y` | Accept the suggestion (also auto-imports and expands snippets) |
| Insert | `Ctrl+Space` | Open the completion menu manually |
| Insert | `Ctrl+b` / `Ctrl+f` | Scroll the docs popup up/down |
| Insert/Select | `Ctrl+l` / `Ctrl+h` | Expand the snippet / jump to the next or previous field |

`Enter` does **not** accept a suggestion. Use `Ctrl+y`.

Suggestions come from LSP, snippets (`friendly-snippets`), words in open
buffers, and file paths.

### Neo-tree (file explorer)

Opening it:

| Mode | Shortcut | Action |
| --- | --- | --- |
| Normal | `Space e` | Toggle the explorer on the left |
| Normal | `\` | Reveal the current file in the explorer |
| Normal | `Space n g s` | Git status in a floating window |
| Shell | `nvim .` | Open a folder; the explorer opens automatically |

Hidden in the explorer: the folders in [Ignored folders](#ignored-folders),
plus `.DS_Store` and `thumbs.db`. Press `H` to show them temporarily.

Inside the explorer (all views):

| Key | Action |
| --- | --- |
| `Enter`, `l`, double-click | Open |
| `Space` | Expand/collapse a folder |
| `C` | Collapse the folder |
| `z` | Collapse all |
| `P` | Toggle a floating preview |
| `s` / `S` | Open in a vertical/horizontal split |
| `t` | Open in a new tab |
| `w` | Pick a window to open in |
| `a` | New file (end the name with `/` to create a folder) |
| `A` | New folder |
| `d` | Delete |
| `r` | Rename |
| `y` / `x` / `p` | Copy / cut / paste |
| `c` | Copy to a path |
| `m` | Move to a path |
| `i` | File details |
| `R` | Refresh |
| `<` / `>` | Previous/next view (files, buffers, git) |
| `q` | Close |
| `Esc` | Cancel the preview or close the float |
| `?` | Help with every key |

Files view only:

| Key | Action |
| --- | --- |
| `Backspace` | Go to the parent folder |
| `.` | Set the folder as root |
| `H` | Show/hide hidden files |
| `/` | Fuzzy find |
| `D` | Fuzzy find folders |
| `#` | Fuzzy sort |
| `f` | Filter |
| `Ctrl+x` | Clear the filter |
| `[g` / `]g` | Previous/next git-modified file |
| `o` then `c`/`d`/`g`/`m`/`n`/`s`/`t` | Order by created/diagnostics/git/modified/name/size/type |

Buffers view only: `b d` deletes a buffer, `Backspace` goes up, `.` sets the
root, and `o` + letter changes the order.

Git status view (`Space n g s`):

| Key | Action |
| --- | --- |
| `A` | Stage all |
| `g a` | Stage the file |
| `g u` | Unstage the file |
| `g r` | Revert the file (**discards changes**) |
| `g c` | Commit |
| `g p` | Push |
| `g g` | Commit and push |

---

## Formatting and linting

Files are formatted **automatically on save** (`Ctrl+s`, `:w`, or the
auto-save when leaving Insert mode). Use `Space s n` to save without
formatting. Only none-ls formats, so a file is never formatted twice.

| File type | Tool |
| --- | --- |
| JS, TS, JSX, TSX, CSS, SCSS, HTML, JSON, YAML, Markdown, GraphQL | `prettierd` |
| Lua | `stylua` |
| Shell | `shfmt` (4-space indent) |
| Terraform | `terraform fmt` (needs `terraform` installed) |
| Makefile | `checkmake` (lint only) |

`prettierd` keeps one small Prettier process running, so saving takes
milliseconds instead of starting Node every time. It uses the project's own
`prettier` version and `.prettierrc` when they exist. If you change
`.prettierrc`, run `:!prettierd restart`. Tailwind class sorting works
automatically if the project has `prettier-plugin-tailwindcss` installed.

Prisma files are not formatted on save. Run `:lua vim.lsp.buf.format()` in a
`.prisma` file to format it.

## Ignored folders

These folders never appear in the file tree or in Telescope searches, at any
depth (so `apps/web/.next` and `packages/ui/dist` are hidden too):

`node_modules`, `.git`, `.next`, `out`, `dist`, `build`, `coverage`, `.turbo`,
`.vercel`, `.cache`

- Only exact folder names match: `build-utils/` or `src/builder/` still show.
- To change the list, edit `lua/core/ignore.lua`. The tree and search both use it.
- Search uses `ripgrep` with these folders excluded, so it never walks into
  `node_modules`. This keeps it fast on a slow disk or CPU.
- `gd` (go to definition) can still open a library's type file inside
  `node_modules`. That is on purpose.

## Useful commands

### Plugins (lazy.nvim)

| Command | Action |
| --- | --- |
| `:Lazy` | Open the plugin manager UI |
| `:Lazy sync` | Install, update, and clean plugins in one go |
| `:Lazy update` | Update plugins |
| `:Lazy clean` | Delete plugins no longer in the config |
| `:Lazy restore` | Go back to the versions in `lazy-lock.json` |
| `:Lazy profile` | Show what slows down startup |

### Language tools (Mason / LSP)

| Command | Action |
| --- | --- |
| `:Mason` | Open the Mason UI (`i` install, `X` uninstall, `U` update) |
| `:MasonToolsInstall` | Install any missing tools from the config |
| `:MasonToolsUpdate` | Update all tools |
| `:MasonUninstall <name>` | Remove a tool, e.g. `:MasonUninstall eslint_d` |
| `:checkhealth vim.lsp` | Show which servers are attached and why |
| `:lsp restart` | Restart language servers (Neovim 0.12) |
| `:NullLsInfo` | Show the formatters and linters active for the file |

### Treesitter

| Command | Action |
| --- | --- |
| `:TSInstall <lang>` | Install a parser |
| `:TSUpdate` | Update all parsers (also runs after a plugin update) |
| `:TSUninstall <lang>` | Remove a parser |
| `:checkhealth nvim-treesitter` | Check the parsers and the `tree-sitter` CLI |

### Git (fugitive)

| Command | Action |
| --- | --- |
| `:Git` | Status window (`s` stage, `u` unstage, `=` diff, `cc` commit) |
| `:Git blame` | Blame for the file |
| `:Gdiffsplit` | Diff the file against the index |
| `:Git log` / `:Git push` / `:Git pull` | Run any git command |

### Telescope

| Command | Action |
| --- | --- |
| `:Telescope` | List all pickers |
| `:Telescope git_status` / `git_commits` / `git_branches` | Git pickers |
| `:TodoTelescope` | Search TODO/FIXME comments in the project |

### General

| Command | Action |
| --- | --- |
| `:checkhealth` | Check that everything is set up |
| `:messages` | Show recent messages and errors |
| `:map`, `:nmap`, `:imap` | List mappings by mode |

## Behavior notes

- **Auto-save:** leaving Insert mode saves the file if it changed (and formats it).
- Absolute line numbers. No line wrap and no search highlight by default.
- 4-space indent by default; `vim-sleuth` switches to match each file.
- Search ignores case unless you type a capital letter.
- The system clipboard is shared (`unnamedplus`). On Linux, install
  `wl-clipboard` (Wayland) or `xclip` (X11).
- Persistent undo is on. Swap and backup files are off.
- New splits open below/right.
- Diagnostics refresh after you leave Insert mode, not on every keystroke.
- Treesitter is skipped for files over 512 KB, so huge logs and dumps stay fast.

## Low-end laptop tips

- **Run Neovim in a light terminal**: `foot`, `alacritty`, `kitty`, or your
  desktop's default. Avoid Electron-based terminals.
- **Open the project root** (`nvim .`) so each language server indexes only
  that project.
- **Each language server is a separate process** that starts only when you
  open a file of that type. `ts_ls` on a large monorepo is the heaviest. Use
  `:checkhealth vim.lsp` to see what is running.
- **Uninstall tools you don't use**: `:Mason`, then `X` on the package. After
  this update you can remove the Python tools, `eslint_d`, and the old `prettier`:
  ```vim
  :MasonUninstall python-lsp-server ruff eslint_d prettier
  ```
- If auto-save plus format-on-save feels slow, delete the `InsertLeave`
  autocmd at the bottom of `init.lua` and save with `Ctrl+s` yourself.
- `:Lazy profile` shows plugin startup cost.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| No Tailwind class completion | The project needs a `tailwind.config.*`, a `postcss.config.*`, or `tailwindcss` in `package.json`. Check with `:checkhealth vim.lsp` |
| Formatting ignores your Prettier config | Run `:!prettierd restart` |
| No syntax colors for a language | Install the `tree-sitter` CLI (0.26.1+), then `:TSInstall <lang>` or restart Neovim. Check with `:checkhealth nvim-treesitter` |
| Icons show as boxes or `?` | Install a Nerd Font and select it in your terminal |
| `Space s f` / `Space s g` find nothing | Install `ripgrep` (`rg`). Both searches use it |
| `telescope-fzf-native` error | Install `make` and `gcc`, then `:Lazy build telescope-fzf-native.nvim` |
| A Mason install fails | Open `:Mason`, highlight the package, and press `Enter` to see the log. Usually `node`, `npm`, or `unzip` is missing |
| Clipboard doesn't work | Install `wl-clipboard` or `xclip` |
