# Yoru Neovim Starter

A minimal, opinionated Neovim configuration on top of [LazyVim](https://github.com/LazyVim/LazyVim), derived from [YoruNeovim](https://github.com/ae-orlando/YoruNeovim).

> [!NOTE]
> This is the stripped-down sibling of YoruNeovim: the same dynamic theming and language tooling, without the personal vault workflow (notes, taskwarrior, Obsidian, lab scaffolding). Use it as a base and grow it into your own config.

## What's included

| Feature                    | Description                                                                                                            |
| :------------------------- | :--------------------------------------------------------------------------------------------------------------------- |
| **Dynamic theming**        | Wallpaper-adaptive colors via `matugen.nvim`, falling back to **Catppuccin Mocha** when matugen is not installed.      |
| **Markdown reading**       | Heading indicators in the sign column, concealed `#` markers, a wrap/spell reading profile, and LazyVim-default folds. |
| **LSP / language tooling** | Pre-configured LSPs for JavaScript/TypeScript, Python, Rust, and more; inlay hints off by default.                     |
| **Formatting / lint**      | Auto-format off; `<leader>fp` formats and `<leader>fl` lints on demand.                                                |
| **Git integration**        | Signs, history and diffs without leaving the buffer.                                                                   |
| **Session management**     | `<leader>Sl` saves and restores project sessions.                                                                      |
| **UI polish**              | Statusline, buffer tabs, dashboard, command panel, zen mode and trouble diagnostics.                                   |

## What's not included

The personal layer of YoruNeovim: vault note capture and templates, taskwarrior integration, Obsidian hand-off, lab scaffolding, and vault-rooted doc-image resolution. Everything else is shared with the full config.

## Prerequisites

- Neovim **0.12+** built with LuaJIT
- **Git**
- **ripgrep**, **fd** and **fzf** for search and picker workflows
- A **Nerd Font** and a clipboard provider (for example `wl-clipboard` on Wayland)
- Node.js/npm, Python 3 and a Rust toolchain for the optional language tooling and formatters

Optional: Matugen writing `~/.config/matugen/themes/nvim-colors.json` for the wallpaper-adaptive palette. Without it the editor falls back to Catppuccin Mocha.

## Installation

### Try without replacing your existing setup

```bash
git clone https://github.com/ae-orlando/YoruNeovim-starter.git "${XDG_CONFIG_HOME:-$HOME/.config}/yoru-starter"
NVIM_APPNAME=yoru-starter nvim
```

`NVIM_APPNAME=yoru-starter` keeps Neovim's configuration, plugin data, state and cache separate from the default `nvim` directories. Keep using that prefix when launching this installation.

### Use as your default

Move any existing Neovim configuration to a backup location first, then clone into the default location; Git refuses to clone over a non-empty directory:

```bash
git clone https://github.com/ae-orlando/YoruNeovim-starter.git "${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
nvim
```

On first run, `lua/config/lazy.lua` bootstraps `lazy.nvim`. Allow plugin and tool installation to finish, then inspect `:Lazy`, `:Mason` and `:checkhealth`.

## Usage

The leader key is **Space**. Press it and wait for Which-key to list the available groups, or read `lua/config/keymaps.lua`.

## Customization

| Goal                                      | File                                                   |
| :---------------------------------------- | :----------------------------------------------------- |
| Keymaps                                   | `lua/config/keymaps.lua`                               |
| Options                                   | `lua/config/options.lua`                               |
| Autocmds and the markdown reading profile | `lua/config/autocmds.lua`                              |
| Theme and syntax accents                  | `lua/plugins/colorscheme.lua`, `lua/config/syntax.lua` |
| New plugins                               | drop a spec into `lua/plugins/`                        |

## Checks

CI runs these on every push; run them before publishing your own changes:

```bash
stylua --check lua tests/run.lua init.lua
prettier --check README.md
markdownlint README.md
jq empty lazyvim.json lazy-lock.json .neoconf.json
nvim --headless -u NONE -i NONE -n -l tests/run.lua
```

## Screenshots

|                                      Mint dashboard                                       |                                     Mint editor                                     |
| :---------------------------------------------------------------------------------------: | :---------------------------------------------------------------------------------: |
| ![Yoru starter dashboard with a mint wallpaper-derived accent](assets/dashboard-mint.png) | ![Yoru starter editor with a mint wallpaper-derived accent](assets/editor-mint.png) |

## Credits

Derived from [YoruNeovim](https://github.com/ae-orlando/YoruNeovim) by ae-orlando, itself built on [LazyVim](https://github.com/LazyVim/LazyVim). Licensed under the Apache License 2.0 — see `LICENSE`.
