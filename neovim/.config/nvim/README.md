## Installation

This config is part of the dotfiles repo (it used to be its own repo,
neovim-config, and was folded in with its history). Clone the dotfiles repo,
then link this folder to Neovim's config location:

- macOS / Linux / WSL: `stow neovim` from the dotfiles root (or `install_all.sh`).
  NixOS links it through Home Manager instead.

- Windows: a directory junction (no admin rights or Developer Mode needed)
```bat
mklink /J "%LOCALAPPDATA%\nvim" "C:\path\to\dotfiles\neovim\.config\nvim"
```

Neovim writes its plugin lockfile (`nvim-pack-lock.json`) into this folder.
Commit it to sync plugin versions across machines.

## Plugin Manager (Neovim 0.12)

This config now uses Neovim's built-in plugin manager: vim.pack.

Requirements:
- Neovim 0.12+
- git available in PATH

First startup installs missing plugins automatically.

Useful commands:
```vim
:lua vim.pack.update()
:lua vim.pack.get()
```
