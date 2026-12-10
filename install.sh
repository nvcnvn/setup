#!/usr/bin/env bash
# Set up kitty + Neovim (LazyVim + Claude) + Helix on macOS or Linux. Safe to re-run.
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"

# Homebrew (works on Linux too)
if ! command -v brew >/dev/null; then
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
for b in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew /usr/local/bin/brew; do
  [ -x "$b" ] && eval "$("$b" shellenv)" && break
done
brew bundle --file="$REPO/Brewfile"

# Linux: kitty and fonts aren't Homebrew casks there
if [ "$(uname)" = Linux ]; then
  if ! command -v kitty >/dev/null && [ ! -x ~/.local/kitty.app/bin/kitty ]; then
    curl -fsSL https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin launch=n
    mkdir -p ~/.local/bin ~/.local/share/applications
    ln -sf ~/.local/kitty.app/bin/kitty ~/.local/kitty.app/bin/kitten ~/.local/bin/
    cp ~/.local/kitty.app/share/applications/kitty.desktop ~/.local/share/applications/
    sed -i "s|Icon=kitty|Icon=$HOME/.local/kitty.app/share/icons/hicolor/256x256/apps/kitty.png|; s|Exec=kitty|Exec=$HOME/.local/kitty.app/bin/kitty|" \
      ~/.local/share/applications/kitty.desktop
  fi
  fonts=~/.local/share/fonts
  mkdir -p "$fonts"
  if ! fc-list 2>/dev/null | grep -q "JetBrainsMono Nerd Font"; then
    curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz \
      | tar -xJ -C "$fonts"
  fi
  if ! fc-list 2>/dev/null | grep -q "Noto Sans Mono"; then
    for w in Regular Bold; do
      curl -fsSL -o "$fonts/NotoSansMono-$w.ttf" \
        "https://github.com/notofonts/notofonts.github.io/raw/main/fonts/NotoSansMono/hinted/ttf/NotoSansMono-$w.ttf"
    done
  fi
  fc-cache -f "$fonts" >/dev/null 2>&1 || true
fi

# Link configs; back up anything already there
link() {
  local src="$1" dst="$2"
  [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ] && return
  [ -e "$dst" ] || [ -L "$dst" ] && mv "$dst" "$dst.bak-$(date +%Y%m%d%H%M%S)"
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "linked $dst -> $src"
}
link "$REPO/nvim" ~/.config/nvim
link "$REPO/kitty/kitty.conf" ~/.config/kitty/kitty.conf
link "$REPO/kitty/current-theme.conf" ~/.config/kitty/current-theme.conf

# Plugins (pinned by lazy-lock.json) and language servers
nvim --headless "+Lazy! restore" +qa
missing=()
for s in basedpyright gopls rust-analyzer; do
  [ -x ~/.local/share/nvim/mason/bin/$s ] || missing+=("$s")
done
if [ ${#missing[@]} -gt 0 ]; then
  nvim --headless "+Lazy! load mason.nvim" "+MasonInstall ${missing[*]}" +qa
fi
echo "Done. Restart kitty."
