# nvim_cj

My Neovim config: small, Lua-only, built on [lazy.nvim](https://github.com/folke/lazy.nvim).
Focus: Python and Markdown / LaTeX writing (German + English spell checking).

Used on my laptop (Manjaro) and my Raspberry Pi (Debian, arm64).

## Requirements

| | Why |
|---|---|
| **Neovim ≥ 0.11** | uses the native LSP config (`lsp/pyright.lua` + `vim.lsp.enable`) |
| `git` | lazy.nvim clones the plugins |
| `nodejs`, `npm` | Mason needs them to install `pyright` |
| a [Nerd Font](https://www.nerdfonts.com/) in the terminal | icons in the status line |
| `wl-clipboard` or `xclip` (desktop) | system clipboard (`clipboard = "unnamedplus"`) |

## Install

```bash
# back up an existing config first
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null

git clone https://github.com/CarlJar/nvim_cj ~/.config/nvim
nvim --headless "+Lazy! restore" +qa     # plugins at the versions in lazy-lock.json
nvim "+MasonInstall pyright ruff"        # Python LSP + formatter
```

On first open of a Markdown/text file, Neovim asks to download the German spell file — answer `y`.

## Structure

```
~/.config/nvim/
├── init.lua             # options, keymaps, spell autocmd, lazy bootstrap, colorscheme, LSP enable
├── lua/plugins/init.lua # plugin list (lazy.nvim specs)
├── lsp/pyright.lua      # pyright settings (native Neovim 0.11 LSP config)
└── lazy-lock.json       # pinned plugin versions — commit it after :Lazy update
```

## Plugins

| Plugin | Purpose |
|---|---|
| catppuccin (mocha) | colorscheme |
| lualine | status line (mode, branch, diff, diagnostics) |
| gitsigns | git changes in the sign column |
| which-key | popup with available keymaps after pressing `<leader>` |
| nvim-cmp + LuaSnip | completion (LSP, snippets, buffer words, paths) |
| mason | installs LSP servers / formatters |
| nvim-lspconfig | LSP defaults |
| conform | formatting — `ruff_format` for Python, on save |
| markview | rendered Markdown in the buffer |
| vim-table-mode | Markdown tables that align themselves |

## Keymaps

Leader is **Space**.

| Key | Mode | Does |
|---|---|---|
| `<leader>f` | n | format file |
| `<leader>us` | n | toggle spell check |
| `<leader>tm` | n | toggle table mode (Markdown) |
| `<Esc>` | n | clear search highlight |
| `<C-Space>` | i | open completion menu |
| `<Tab>` / `<S-Tab>` | i | next / previous completion item |
| `<CR>` | i | accept completion |

Built into Neovim when an LSP is attached:

| Key | Does |
|---|---|
| `K` | hover documentation |
| `grn` | rename symbol |
| `gra` | code action |
| `grr` | references |
| `[d` / `]d` | previous / next diagnostic |
| `<C-w>d` | show diagnostic under cursor |

## Behaviour

- Python files are formatted with ruff **on every save**
- Spell check (`de`, `en_us`) + soft wrap turn on for markdown, text, gitcommit, tex
- pyright runs in `basic` type-checking mode, diagnostics for open files only

## Updating

```bash
nvim "+Lazy update"          # update plugins
git add lazy-lock.json && git commit -m "Update plugins" && git push
```

On other machines, `git pull` then `nvim "+Lazy! restore" +qa` to get the same versions.
