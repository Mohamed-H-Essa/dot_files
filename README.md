# Dotfiles

macOS development environment config.

## What's included

| Config | Path |
|---|---|
| Zsh | `.zshrc`, `.zprofile` |
| Git | `.gitconfig` |
| Tmux | `.tmux.conf` |
| Neovim | LazyVim-based config |
| AeroSpace | Tiling window manager |
| SketchyBar | Status bar |
| Claude Code | Settings + statusline |

## Install

```sh
git clone git@github.com:Mohamed-H-Essa/dot_files.git ~/dot_files
cd ~/dot_files
chmod +x install.sh
./install.sh
```

Existing files are backed up to `<filename>.bak` before symlinking.

## Dependencies

```sh
# Core
brew install tmux neovim git

# Window management
brew install --cask aerospace
brew tap FelixKratz/formulae && brew install sketchybar

# Shell
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Node (for nvm)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
```

## Secrets

API keys are not stored in this repo. Export them manually or source from `~/.secrets`:

```sh
echo 'export Z_AI_API_KEY="your-key-here"' >> ~/.secrets
echo 'source ~/.secrets' >> ~/.zshrc
```
