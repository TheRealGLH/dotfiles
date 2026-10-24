## Installation

- Bash & ZSH
```sh
git clone https://github.com/TheRealGLH/neovim-config.git "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
```

- Powershell
```
git clone https://github.com/TheRealGLH/neovim-config.git $env:USERPROFILE\AppData\Local\nvim\ 
```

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
