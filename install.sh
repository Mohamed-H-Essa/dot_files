#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

link() {
  local src="$1" dst="$2"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "  backup: $dst -> ${dst}.bak"
    mv "$dst" "${dst}.bak"
  fi
  ln -sfn "$src" "$dst"
  echo "  linked: $dst -> $src"
}

echo "=== Dotfiles installer ==="
echo ""

# Shell
echo "[shell]"
link "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
link "$DOTFILES_DIR/zprofile" "$HOME/.zprofile"

# Git
echo "[git]"
link "$DOTFILES_DIR/gitconfig" "$HOME/.gitconfig"

# Tmux
echo "[tmux]"
link "$DOTFILES_DIR/tmux.conf" "$HOME/.tmux.conf"

# Neovim
echo "[nvim]"
mkdir -p "$HOME/.config"
link "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"

# AeroSpace
echo "[aerospace]"
mkdir -p "$HOME/.config/aerospace"
link "$DOTFILES_DIR/aerospace/aerospace.toml" "$HOME/.config/aerospace/aerospace.toml"

# SketchyBar
echo "[sketchybar]"
link "$DOTFILES_DIR/sketchybar" "$HOME/.config/sketchybar"

# Claude Code
echo "[claude]"
mkdir -p "$HOME/.claude"
link "$DOTFILES_DIR/claude/settings.json" "$HOME/.claude/settings.json"
link "$DOTFILES_DIR/claude/statusline.sh" "$HOME/.claude/statusline.sh"
chmod +x "$HOME/.claude/statusline.sh"

echo ""
echo "Done. Existing files were backed up with .bak extension."
echo ""
echo "Reminders:"
echo "  - Set Z_AI_API_KEY in ~/.secrets or export it manually"
echo "  - Sound effects need to be in ~/sound_effects/sounds/"
echo "  - Run 'tmux source ~/.tmux.conf' to reload tmux"
echo "  - Neovim plugins will auto-install on first launch"
