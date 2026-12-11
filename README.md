# My Neovim Configuration

This Neovim configuration is designed for modern developers who work across multiple languages, with a focus on web development in TypeScript, system development in Rust, and general-purpose coding.


## Why Neovim?

- **Fast navigation** with Vim motions for efficient text editing
- **Extensive plugin ecosystem** for any development workflow
- **Customizable in Lua** instead of Vimscript ❤️

## Features

- 🔍 **Telescope** — Fuzzy finding for files, grep, buffers, and LSP references
- 🌳 **Treesitter** — Advanced syntax highlighting and code understanding
- 💡 **LSP Support** — IntelliSense, code actions, go-to-definition, and more (native `vim.lsp` API)
- ✨ **Autocompletion** — Context-aware completions with snippets
- 📁 **File Explorer** — nvim-tree with git integration (oil.nvim available as a buffer-based alternative)
- 🎨 **VS Code Theme** — Familiar dark theme with transparency
- 🔧 **Formatting** — Prettier integration for web development
- 🦀 **Rust Tools** — Enhanced Rust development experience
- 📊 **Git Integration** — Fugitive, gitsigns (hunk navigation, staging, and blame), and diff tools
- 💾 **Session Management** — Auto-save and restore sessions
- 📝 **Modern UI** — Noice command line, notifications, and status line

## Requirements

| Requirement | Purpose | Installation |
|------------|---------|--------------|
| **Neovim 0.12+** | Core editor (native `vim.lsp.config` API and treesitter `main` branch) | [neovim.io](https://neovim.io) or `brew install neovim` |
| **Git** | Plugin management & fugitive | `sudo apt install git` or `brew install git` |
| **Node.js & npm** | TypeScript LSP, Prettier | [nodejs.org](https://nodejs.org) or use nvm |
| **ripgrep** | Telescope live grep | `sudo apt install ripgrep` or `brew install ripgrep` |
| **Nerd Font** | Icons in file tree and UI | [nerdfonts.com](https://www.nerdfonts.com/) |

### Recommended (for specific languages)

| Dependency | Purpose | Installation |
|------------|---------|--------------|
| **Rust & Cargo** | Rust development | [rustup.rs](https://rustup.rs) |
| **Python 3** | Python development | System package manager |
| **tree-sitter CLI** | Parser auto-installation | `brew install tree-sitter-cli` or `npm install -g tree-sitter-cli` |
| **prettier** | Code formatting | `npm install -g prettier` |

### Nerd Font Installation

This configuration uses icons extensively. Install a Nerd Font for the best experience:

```bash
# Ubuntu/Debian
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
curl -fLO https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/FiraCode.zip
unzip FiraCode.zip
fc-cache -fv

# macOS (via Homebrew)
brew tap homebrew/cask-fonts
brew install --cask font-fira-code-nerd-font
```

Then set your terminal emulator to use **FiraCode Nerd Font**.

## Installation

1. **Backup your existing configuration** (if any):

   ```bash
   mv ~/.config/nvim ~/.config/nvim.backup
   ```

2. **Clone this repository**:

   ```bash
   git clone https://github.com/marquesVF/init.lua.git ~/.config/nvim
   ```

3. **Open Neovim**:

   ```bash
   nvim
   ```

   On first launch, [lazy.nvim](https://github.com/folke/lazy.nvim) will automatically install itself and all plugins. Persistent undo history is created automatically under `stdpath("state")/undo`.

4. **Install language servers** (automatic via Mason):

   The configuration will automatically install these LSP servers on first use:
   - `ts_ls` — TypeScript/JavaScript
   - `eslint` — JavaScript/TypeScript linting
   - `pyright` — Python
   - `rust_analyzer` — Rust
   - `lua_ls` — Lua
   - `cssls` — CSS
   - `jsonls` — JSON
   - `lemminx` — XML
   - `cucumber_language_server` — Cucumber/Gherkin

   You can also manually install/update servers with `:Mason`.

## Key Mappings

**Leader key:** `Space`

### General

| Mapping | Description |
|---------|-------------|
| `<leader>q` | Close current buffer (refuses if modified; force with `:bd!`) |
| `<leader>ca` | Copy absolute file path to clipboard |
| `<leader>cp` | Copy relative file path to clipboard |
| `<leader>da` | Close all buffers except current |
| `<leader>ls` | List buffers |
| `<leader>f` | Format current file |
| `<leader>tw` | Toggle line wrapping in the current window |
| `<leader>s` | Search word under cursor (visual mode: search selection) |
| `<leader>pv` | Open netrw file explorer |
| `<leader><leader>` | Reload configuration |
| `<leader>?` | Search documented shortcuts in a floating picker (by key or description; `<C-d>`/`<C-u>` scroll the preview) |

### Navigation

| Mapping | Description |
|---------|-------------|
| `<C-h/j/k/l>` | Move between splits |
| `<C-d>` | Scroll down (centered) |
| `<C-u>` | Scroll up (centered) |
| `n` / `N` | Next/previous search result (centered) |
| `<leader>qf` | Go to first error in quickfix list |
| `[q` / `]q` | Previous/next quickfix item (centered) |

### Telescope (Fuzzy Finder)

| Mapping | Description |
|---------|-------------|
| `<leader>ff` | Find files |
| `<C-p>` | Git files |
| `<leader>fg` | Live grep (search text) |
| `<leader>fr` | Resume the most recent Telescope search |
| `<C-k>` / `<C-j>` | In a Telescope prompt, previous/next search text |
| `<C-d>` / `<C-u>` | In a Telescope prompt, scroll the preview down/up |
| `<C-f>` | In a Telescope prompt, scroll the preview left |
| `<leader>fb` | List open buffers |

### File Tree (nvim-tree)

| Mapping | Description |
|---------|-------------|
| `<C-n>` | Toggle file tree (preserves window size) |
| `<leader>it` | Reveal current file in tree |
| `l` | Open file/expand folder |
| `h` | Collapse folder |
| `v` | Open in vertical split |
| `<leader>sg` | Live grep in the folder under the cursor (pre-filled with the word under the cursor) |
| `<leader>sG` | Live grep in the folder under the cursor (empty prompt to type a new query) |

> The `<leader>sg` / `<leader>sG` mappings are local to the tree window. If the cursor is
> on a file, the search is scoped to that file's parent folder.

### Buffers (barbar)

| Mapping | Description |
|---------|-------------|
| `<leader>,` / `<leader>.` | Previous/next buffer |
| `<leader><` / `<leader>>` | Move current buffer left/right |
| `<leader>1` – `<leader>9` | Go to buffer at position N |
| `<leader>0` | Go to last buffer |
| `<leader>c` | Close buffer |
| `<C-w><C-p>` | Buffer picker mode |
| `<leader>bb` / `<leader>bd` / `<leader>bl` | Order buffers by number/directory/language |

### LSP

| Mapping | Description |
|---------|-------------|
| `gd` | Go to definition |
| `K` | Hover documentation |
| `<leader>gr` | Find references |
| `<leader>rn` | Rename symbol |
| `<leader>ga` | Code actions |
| `<leader>of` | Open diagnostics float |
| `<leader>vws` | Workspace symbol search |
| `[d` / `]d` | Next/previous diagnostic |
| `<C-h>` (insert) | Signature help |

### TypeScript Specific

| Mapping | Description |
|---------|-------------|
| `<leader>oi` | Organize imports |
| `<leader>oa` | Add missing imports |

### Git

| Mapping | Description |
|---------|-------------|
| `<leader>gib` | Git blame (fugitive) |
| `<leader>gid` | Git diff (fugitive) |
| `<leader>gdf` | Git diff (vertical split) |
| `<leader>gim` | Git mergetool (fugitive) |
| `:Browse <url>` | Open URL in browser |

#### Git Hunks (gitsigns)

| Mapping | Description |
|---------|-------------|
| `]c` / `[c` | Jump to next/previous git change (counts supported, e.g. `2]c`) |
| `]C` / `[C` | Jump to the last/first git change (wrapping) |
| `<leader>hp` | Preview hunk under cursor |
| `<leader>hb` | Blame current line |
| `<leader>hs` / `<leader>hr` | Stage / reset hunk (visual mode supported) |
| `<leader>hS` / `<leader>hR` | Stage / reset entire buffer |
| `<leader>hu` | Undo stage |

### Rust

| Mapping | Description |
|---------|-------------|
| `<leader>rr` | Rust runnables |

### Terminal

| Mapping | Description |
|---------|-------------|
| `<leader>nt` | New horizontal terminal (enters insert mode) |
| `<leader>nvt` | New vertical terminal (enters insert mode) |
| `<Esc>` (terminal) | Exit terminal mode |

### Window Management

| Mapping | Description |
|---------|-------------|
| `<leader>=` | Increase window height |
| `<leader>-` | Decrease window height |

### Visual Mode

| Mapping | Description |
|---------|-------------|
| `J` | Move selected lines down |
| `K` | Move selected lines up |

## Plugin List

| Plugin | Description |
|--------|-------------|
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP server configurations |
| [mason.nvim](https://github.com/williamboman/mason.nvim) | LSP server manager |
| [mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim) | Bridge between mason and lspconfig |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Autocompletion |
| [LuaSnip](https://github.com/L3MON4D3/LuaSnip) | Snippet engine |
| [lspkind.nvim](https://github.com/onsails/lspkind.nvim) | Icons in completion menu |
| [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) | File explorer |
| [barbar.nvim](https://github.com/romgrk/barbar.nvim) | Buffer line |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Status line |
| [noice.nvim](https://github.com/folke/noice.nvim) | UI for messages and cmdline |
| [nvim-notify](https://github.com/rcarriga/nvim-notify) | Notification manager |
| [vscode.nvim](https://github.com/Mofiqul/vscode.nvim) | VS Code color scheme (active) |
| [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) | Tokyo Night color scheme (alternative) |
| [vim-fugitive](https://github.com/tpope/vim-fugitive) | Git integration |
| [vim-rhubarb](https://github.com/tpope/vim-rhubarb) | GitHub integration for fugitive |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git change signs in the gutter, hunk navigation, and staging |
| [nvim-blame-line](https://github.com/tveskag/nvim-blame-line) | Git blame in status line |
| [rustaceanvim](https://github.com/mrcjkb/rustaceanvim) | Rust development tools |
| [none-ls.nvim](https://github.com/nvimtools/none-ls.nvim) | LSP-based formatting/diagnostics |
| [prettier.nvim](https://github.com/MunifTanjim/prettier.nvim) | Prettier integration |
| [auto-session](https://github.com/rmagatti/auto-session) | Session management |
| [auto-save.nvim](https://github.com/Pocco81/auto-save.nvim) | Save on focus lost/idle |
| [undotree](https://github.com/mbbill/undotree) | Undo history visualizer |
| [auto-pairs](https://github.com/jiangmiao/auto-pairs) | Auto-close brackets |
| [nerdcommenter](https://github.com/preservim/nerdcommenter) | Code commenting |
| [goto-preview](https://github.com/rmagatti/goto-preview) | Floating preview windows |
| [lspsaga.nvim](https://github.com/glepnir/lspsaga.nvim) | Enhanced LSP UI |
| [nvim-dap](https://github.com/mfussenegger/nvim-dap) | Debug Adapter Protocol |
| [oil.nvim](https://github.com/stevearc/oil.nvim) | File explorer as buffer |
| [markview.nvim](https://github.com/OXY2DEV/markview.nvim) | Markdown preview |
| [csvview.nvim](https://github.com/hat0uma/csvview.nvim) | CSV file viewer |
| [vim-jsx-pretty](https://github.com/maxmellon/vim-jsx-pretty) | JSX/TSX syntax highlighting |

## Troubleshooting

### Icons not displaying correctly
Make sure you have a Nerd Font installed and configured in your terminal emulator.

### Live grep not working
Install ripgrep: `sudo apt install ripgrep` or `brew install ripgrep`

### LSP not starting
Run `:Mason` to check if language servers are installed. You can manually install them from the Mason UI.

### Treesitter parsers missing
Run `:TSUpdate` to update/install all parsers, or `:TSInstall <language>` for specific ones.

### Plugin errors on startup
Run `:Lazy sync` to ensure all plugins are properly installed and updated.

## License

See [LICENSE](./LICENSE) file.