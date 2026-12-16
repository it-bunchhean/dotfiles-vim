# Development Environment Setup

These are my local configurations for my development environments.

Hopefully, they will be helpful to some of you. Feel free to explore, use, and customize them. Enjoy!

## Vim

**File:** [`vimrc.vim`](vimrc.vim)

**Location:** `~/.vimrc`

Copy the contents of `vimrc.vim` into your `~/.vimrc` file.

### Install vim-plug

**Unix / Linux / macOS**

```bash
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
```

**Windows (PowerShell)**

```powershell
iwr -useb https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim |
    ni $HOME/vimfiles/autoload/plug.vim -Force
```

### Install Plugins

Open Vim from your terminal:

```bash
vim
```

Then run:

```vim
:PlugInstall
```

## Neovim

**File:** [`init.lua`](init.lua)

**Location:** `~/.config/nvim/init.lua`

Copy `init.lua` into your Neovim configuration directory.

## IntelliJ IDEA

**File:** [`ideavimrc.vim`](ideavimrc.vim)

**Location:** `~/.ideavimrc`

This configuration is intended for the IdeaVim plugin in IntelliJ IDEA.
