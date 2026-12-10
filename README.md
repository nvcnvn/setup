# setup

kitty + Neovim (LazyVim, Claude Code, Python/Go/Rust LSP) + Helix, for macOS and Linux.

```sh
git clone git@github.com:nvcnvn/setup.git && cd setup && ./install.sh
```

Linux needs `build-essential procps curl file git` and sudo, for Homebrew
(Debian/Ubuntu: `sudo apt install build-essential procps curl file git`).

`install.sh` is safe to re-run. It:
- installs Homebrew if missing, then everything in `Brewfile`
- on Linux, installs kitty to `~/.local/kitty.app` and the fonts to `~/.local/share/fonts`
- symlinks `~/.config/nvim` and `~/.config/kitty/{kitty.conf,current-theme.conf}` to this repo,
  moving anything already there to `*.bak-<timestamp>`
- installs the plugin versions pinned in `nvim/lazy-lock.json`, plus basedpyright, gopls and rust-analyzer

Edit the configs as usual. They are this repo, so `git commit` saves them.

## Using it

1. `nvim .` in a project, `ctrl+shift+enter` for a kitty split, run `claude`, then `/ide` and choose Neovim.
2. Keys: `space e` tree · `space space` find files · `space /` grep · `space gg` lazygit ·
   `gd` definition · `gr` references · `K` docs · `space aa`/`space ad` accept/deny Claude's diff.
3. kitty: `ctrl+shift+minus` horizontal split · `ctrl+shift+z` zoom the current pane.
