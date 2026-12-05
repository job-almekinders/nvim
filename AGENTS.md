For Neovim version see `.nvim-version`.

## Usable by anyone

Anyone who clones this repo must be able to run it without my personal setup (dotfiles, tmux or terminal config, files in my home folder). Keep what the config needs inside the repo, or take it from Neovim itself (for colours: highlight groups or `lua/config/theme.lua`). A personal setting may only be optional: read it when it exists and fall back to a working default, as `lua/config/theme.lua` does for `~/.dotfiles/theme/current`.
