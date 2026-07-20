# Dotfiles

The setup uses narrow symlinks so this repository never owns all of
`$HOME/.config`.

## Install

```sh
sudo apt install neovim tmux git
cd ~/dev/dotfiles
test ! -L "$HOME/.config"
mkdir -p "$HOME/.config"
ln -sfn "$PWD/nvim/.config/nvim" "$HOME/.config/nvim"
ln -sfn "$PWD/tmux/.tmux.conf" "$HOME/.tmux.conf"
```

Neovim bootstraps `lazy.nvim` and installs the configured language servers on
first launch. Run `:Mason` to inspect or install additional servers.

## Update

```sh
cd ~/dev/dotfiles
nvim --headless "+Lazy! sync" "+quit"
```

GitHub CLI credentials are deliberately not stored here. Authenticate locally
with `gh auth login`.
