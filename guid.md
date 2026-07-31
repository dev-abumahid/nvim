# Neovim Configuration Guide

This guide documents the configuration in this directory. It covers the
configured behavior, daily workflows, and every shortcut explicitly defined by
the configuration.

## Key notation

- `<leader>` is `Space`.
- `<C-x>` means `Ctrl+x`.
- `<S-Tab>` means `Shift+Tab`.
- `<CR>` means `Enter`.
- Normal mode is the default command mode; press `Esc` to return to it.
- Visual mode is entered with `v`, `V`, or `Ctrl+v`.
- Leader sequences must be completed within 300 ms because `timeoutlen=300`.
- A Nerd Font is recommended because the dashboard, statusline, diagnostics,
  explorer, completion menu, and bufferline use icon glyphs.

## Quick start

Open a project from its root:

```sh
nvim .
```

A practical daily workflow is:

1. Press `Space e` to open the file explorer.
2. Use `j`/`k` to select a file and `Enter` or `l` to open it.
3. Use `Space s f` to find a file or `Space s g` to search project text.
4. Use `gd`, `gr`, `Space c a`, and `Space r n` for language-aware navigation
   and edits when an LSP server is attached.
5. Press `Ctrl+s` to save. Supported files are formatted automatically before
   saving.
6. Use `Tab`/`Shift+Tab` to move through open buffers and `Space x` to close
   one.

Run `:Lazy` to inspect, install, or update plugins. Run `:Mason` to inspect
language servers, formatters, and linters.

## Global shortcuts

These mappings work from normal editing windows unless a plugin-local mapping
overrides them.

### Files and buffers

| Mode | Shortcut | Use |
| --- | --- | --- |
| Normal | `Ctrl+s` | Save the current file. Formatting runs first when a formatter is attached. |
| Normal | `Space s n` | Save without running save-time autocommands; use this to bypass auto-formatting. |
| Normal | `Ctrl+q` | Quit the current window. This fails normally if there are unsaved changes. |
| Normal | `Tab` | Go to the next buffer. |
| Normal | `Shift+Tab` | Go to the previous buffer. |
| Normal | `Space x` | Force-delete the current buffer, discarding unsaved changes. |
| Normal | `Space b` | Create a new empty buffer. |

### Editing and movement

| Mode | Shortcut | Use |
| --- | --- | --- |
| Normal/Visual | `Space` | Disabled by itself; it acts as the leader prefix. |
| Normal | `x` | Delete the character under the cursor without replacing the clipboard/register contents. |
| Normal | `Ctrl+d` | Scroll half a page down and center the cursor. |
| Normal | `Ctrl+u` | Scroll half a page up and center the cursor. |
| Normal | `n` | Go to the next search match and center it. |
| Normal | `N` | Go to the previous search match and center it. |
| Normal | `Space l w` | Toggle line wrapping in the current window. |
| Visual | `<` | Indent left and keep the selection active. |
| Visual | `>` | Indent right and keep the selection active. |
| Visual | `p` | Paste over the selection without replacing the last-yanked text. |
| Normal/Visual | `Ctrl+c`, `Ctrl+/`, or `Ctrl+_` | Toggle a line comment for the current line or selected lines. These aliases help with terminal keyboard differences. |

### Splits and tabs

| Mode | Shortcut | Use |
| --- | --- | --- |
| Normal | `Space v` | Create a vertical split to the right. |
| Normal | `Space h` | Create a horizontal split below. |
| Normal | `Space s e` | Make all splits equal size. |
| Normal | `Space x s` | Close the current split. |
| Normal | `Ctrl+h` | Move to the split or tmux pane on the left. |
| Normal | `Ctrl+j` | Move to the split or tmux pane below. |
| Normal | `Ctrl+k` | Move to the split or tmux pane above. |
| Normal | `Ctrl+l` | Move to the split or tmux pane on the right. |
| Normal | `Up` | Reduce the current split height by two rows. |
| Normal | `Down` | Increase the current split height by two rows. |
| Normal | `Left` | Reduce the current split width by two columns. |
| Normal | `Right` | Increase the current split width by two columns. |
| Normal | `Space t o` | Open a new tab page. |
| Normal | `Space t x` | Close the current tab page. |
| Normal | `Space t n` | Go to the next tab page. |
| Normal | `Space t p` | Go to the previous tab page. |

`vim-tmux-navigator` supplies the effective `Ctrl+h/j/k/l` mappings. Outside
tmux they navigate Neovim splits; inside a correctly configured tmux session
they can cross the Neovim/tmux boundary.

### Diagnostics and appearance

| Mode | Shortcut | Use |
| --- | --- | --- |
| Normal | `[d` | Go to the previous diagnostic and open its floating message. |
| Normal | `]d` | Go to the next diagnostic and open its floating message. |
| Normal | `Space d` | Show diagnostics for the cursor position in a floating window. |
| Normal | `Space q` | Put diagnostics into the location list. Open it with `:lopen`. |
| Normal | `Space b g` | Toggle Nord background transparency. |

Diagnostics are shown inline with an icon, error code when available, and
message. They update during Insert mode. The cursor's symbol references are
highlighted after a short pause when the attached language server supports it.

## Searching with Telescope

Hidden files are included. `node_modules`, `.git`, and `.venv` are ignored by
file and text searches.

| Mode | Shortcut | Use |
| --- | --- | --- |
| Normal | `Space s h` | Search Neovim help tags. |
| Normal | `Space s k` | Search active keymaps. |
| Normal | `Space s f` | Find files in the working directory. |
| Normal | `Space s s` | Choose from all Telescope pickers. |
| Normal | `Space s w` | Search for the word under the cursor. |
| Normal | `Space s g` | Live-grep the working directory. |
| Normal | `Space s d` | Search diagnostics. |
| Normal | `Space s r` | Resume the last Telescope picker. |
| Normal | `Space s .` | Search recently opened files. |
| Normal | `Space Space` | Search open buffers. |
| Normal | `Space /` | Fuzzy-search the current buffer in a compact picker. |
| Normal | `Space s /` | Live-grep only the currently open files. |

Configured controls while typing in a Telescope picker:

| Picker mode | Shortcut | Use |
| --- | --- | --- |
| Insert | `Ctrl+k` | Select the previous result. |
| Insert | `Ctrl+j` | Select the next result. |
| Insert | `Ctrl+l` | Open the selected result. |
| Insert | `Ctrl+/` | Show Telescope's picker-specific mappings. |
| Normal | `?` | Show Telescope's picker-specific mappings. |

## Language intelligence (LSP)

These shortcuts are buffer-local: they appear only after a configured language
server attaches to the current file.

| Mode | Shortcut | Use |
| --- | --- | --- |
| Normal | `gd` | Find definitions in Telescope. Use `Ctrl+t` afterward to jump back. |
| Normal | `gr` | Find references in Telescope. |
| Normal | `gI` | Find implementations in Telescope. |
| Normal | `gD` | Go to the declaration. |
| Normal | `Space D` | Find type definitions in Telescope. |
| Normal | `Space d s` | Search symbols in the current document. |
| Normal | `Space w s` | Search symbols across the workspace. |
| Normal | `Space r n` | Rename the symbol under the cursor across the project. |
| Normal/Visual | `Space c a` | Show applicable code actions. |
| Normal | `Space t h` | Toggle inlay hints, when supported by the server. |

Configured servers:

- TypeScript/JavaScript: `ts_ls`
- Python: `ruff` and `pylsp`
- Web: `html`, `cssls`, and `tailwindcss`
- Data/configuration: `jsonls`, `yamlls`, and `sqlls`
- Infrastructure: `dockerls` and `terraformls`
- Neovim Lua: `lua_ls`

Mason automatically installs these servers plus `stylua`.

## Completion and snippets

Completion suggestions come from attached LSP servers, snippets, words in open
buffers, and filesystem paths.

| Mode | Shortcut | Use |
| --- | --- | --- |
| Insert | `Ctrl+n` | Select the next completion item. |
| Insert | `Ctrl+p` | Select the previous completion item. |
| Insert | `Ctrl+b` | Scroll completion documentation up four lines. |
| Insert | `Ctrl+f` | Scroll completion documentation down four lines. |
| Insert | `Ctrl+y` | Accept the selected completion, including auto-import or snippet expansion when supported. |
| Insert | `Ctrl+Space` | Open completion manually. |
| Insert/Snippet | `Ctrl+l` | Expand a snippet or jump to its next field. |
| Insert/Snippet | `Ctrl+h` | Jump to the previous snippet field. |
| Insert/Snippet | `Tab` | Select the next completion item; otherwise expand/jump forward in a snippet; otherwise insert a tab. |
| Insert/Snippet | `Shift+Tab` | Select the previous completion item; otherwise jump backward in a snippet; otherwise perform the normal backward-tab action. |

`Enter` is intentionally not remapped to accept a completion; use `Ctrl+y`.
Brackets, parentheses, and quotes close automatically in Insert mode.

## Neo-tree file explorer

### Opening Neo-tree

| Mode | Shortcut | Use |
| --- | --- | --- |
| Normal | `Space e` | Toggle the filesystem explorer on the left. |
| Normal | `\` | Reveal the current file in Neo-tree. |
| Normal | `Space n g s` | Open the Neo-tree Git-status source in a floating window. |

The explorer shows dotfiles and Git-ignored files, except names explicitly
hidden by the config: `.git`, `.venv`, `.python-version`, `node_modules`,
`__pycache__`, `.virtual_documents`, `.DS_Store`, and `thumbs.db`.

### Common Neo-tree controls

These work in the filesystem, buffer, and Git-status sources unless a
source-specific mapping replaces them.

| Shortcut | Use |
| --- | --- |
| `Space` | Expand or collapse a directory/node. |
| `Enter` or `l` | Open the selected item. |
| Double left-click | Open the selected item. |
| `Esc` | Cancel a preview or close a floating Neo-tree window. |
| `P` | Toggle a floating preview. |
| `S` | Open in a horizontal split. |
| `s` | Open in a vertical split. |
| `t` | Open in a new tab. |
| `w` | Choose a window in which to open the item. |
| `C` | Close the selected directory node. |
| `z` | Close all directory nodes. |
| `a` | Add a file. |
| `A` | Add a directory. |
| `d` | Delete the selected item. |
| `r` | Rename the selected item. |
| `y` | Copy the selected item to Neo-tree's clipboard. |
| `x` | Cut the selected item to Neo-tree's clipboard. |
| `p` | Paste from Neo-tree's clipboard. |
| `c` | Copy the item to a destination path. |
| `m` | Move the item to a destination path. |
| `q` | Close Neo-tree. |
| `R` | Refresh the source. |
| `?` | Show Neo-tree help and active mappings. |
| `<` / `>` | Switch to the previous/next Neo-tree source. |
| `i` | Show file details. |

### Filesystem-source controls

| Shortcut | Use |
| --- | --- |
| `Backspace` | Navigate to the parent directory. |
| `.` | Make the selected directory the explorer root. |
| `H` | Toggle filtered/hidden items. |
| `/` | Open the fuzzy finder. |
| `D` | Fuzzy-find directories. |
| `#` | Use fuzzy sorting. |
| `f` | Apply a typed filter. |
| `Ctrl+x` | Clear the filter. |
| `[g` / `]g` | Go to the previous/next Git-modified item. |
| `o` | Show the ordering submenu. |
| `o c` | Order by creation time. |
| `o d` | Order by diagnostic severity. |
| `o g` | Order by Git status. |
| `o m` | Order by modification time. |
| `o n` | Order by name. |
| `o s` | Order by size. |
| `o t` | Order by type. |

Inside the fuzzy-finder popup, `Down`/`Ctrl+n` moves down and
`Up`/`Ctrl+p` moves up.

### Buffer-source controls

| Shortcut | Use |
| --- | --- |
| `b d` | Delete the selected buffer. |
| `Backspace` | Navigate up. |
| `.` | Set the selected node as root. |
| `o` | Show the ordering submenu. |
| `o c` | Order by creation time. |
| `o d` | Order by diagnostic severity. |
| `o m` | Order by modification time. |
| `o n` | Order by name. |
| `o s` | Order by size. |
| `o t` | Order by type. |

### Git-status-source controls

Open this source with `Space n g s`.

| Shortcut | Use |
| --- | --- |
| `A` | Stage all files. |
| `g u` | Unstage the selected file. |
| `g a` | Stage the selected file. |
| `g r` | Revert the selected file. This discards its changes, so use it carefully. |
| `g c` | Commit staged changes. |
| `g p` | Push commits. |
| `g g` | Commit and push. |
| `o` | Show the ordering submenu. |
| `o c` | Order by creation time. |
| `o d` | Order by diagnostic severity. |
| `o m` | Order by modification time. |
| `o n` | Order by name. |
| `o s` | Order by size. |
| `o t` | Order by type. |

## Formatting and linting

Formatting runs synchronously on `BufWritePre`, immediately before a normal
save, whenever none-ls attaches a formatting source. `Space s n` bypasses it.

| File type | Configured formatter/linter |
| --- | --- |
| Lua | `stylua` formatter |
| Python | Ruff import sorting and Ruff formatting |
| HTML | Prettier |
| JSON | Prettier |
| YAML | Prettier |
| Markdown | Prettier |
| Shell | `shfmt` with four-space indentation |
| Terraform | `terraform_fmt` |
| Makefile | `checkmake` diagnostics |

`eslint_d` is installed, but it is not added to none-ls sources. Prettier's
configured filetype list also omits JavaScript, TypeScript, CSS, and TSX, even
though its nearby comment says “ts/js formatter.” Those filetypes therefore do
not currently receive Prettier formatting from this setup.

## General behavior

- Line numbers are absolute, not relative.
- Tabs are expanded to four spaces by default. `vim-sleuth` may detect and
  override indentation based on the current file.
- Search is case-insensitive unless the pattern contains an uppercase letter.
- Wrapping and search-result highlighting are off by default.
- The system clipboard is used for normal yank, delete, and paste operations.
- Persistent undo is enabled; swap and backup files are disabled.
- New horizontal splits open below and vertical splits open to the right.
- Four context lines and eight context columns are kept around the cursor.
- Treesitter parsers are requested for Lua/Vim, shell, web languages,
  SQL/Prisma, YAML/TOML/Dockerfile, Git ignore files, Markdown, and regex.
- Git gutter signs come from Gitsigns. No custom Gitsigns hunk shortcuts are
  defined.
- `todo-comments` highlights TODO-style annotations without gutter signs.
- `nvim-colorizer` previews colors, and `indent-blankline` draws indent guides.

## Configuration review

The configuration was audited against the files and then launched with Neovim
0.12.4.

### Current startup error

The installed `nvim-treesitter` revision does not contain the legacy
`nvim-treesitter.configs` module, but `lua/plugins/treesitter.lua` sets
`main = "nvim-treesitter.configs"`. Neovim starts, but Lazy reports:

```text
Failed to run `config` for nvim-treesitter
module 'nvim-treesitter.configs' not found
```

Until the Treesitter configuration is migrated to its current API or the plugin
is pinned to a compatible revision, configured parser installation,
Treesitter highlighting, and Treesitter indentation should not be assumed to
work.

### Other review notes

- Startup also reports that `vim.tbl_flatten` is deprecated. This originates
  from plugin code; `:checkhealth vim.deprecated` can identify the caller.
- The completion source list contains `lazydev`, but `folke/lazydev.nvim` is
  not declared as a plugin dependency. Lua-specific LazyDev completion is
  therefore unavailable.
- The config tests `vim.g.have_nerd_font` for Telescope's icon dependency but
  never sets that variable. Other plugins still load `nvim-web-devicons`, so
  icons may work inconsistently unless a Nerd Font is installed and the
  variable is set.
- `Space x` uses `:bdelete!` and the bufferline close action uses `Bdelete!`;
  both can discard unsaved changes.

## Discovering more

This document lists all shortcuts explicitly customized in this config.
Plugins and Neovim also provide commands and default mappings that are not
redefined here:

- `Space s k` searches the mappings active in the current context.
- `:Telescope keymaps` shows searchable active mappings.
- `:map`, `:nmap`, `:vmap`, and `:imap` show mappings by mode.
- Neo-tree `?` and Telescope `Ctrl+/` show context-specific help.
- `:checkhealth` checks Neovim and plugin dependencies.
- `:Lazy` manages plugins; `:Mason` manages external developer tools.
