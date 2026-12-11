# dotfiles

Personal config for macOS.

| Path | Target | Notes |
|---|---|---|
| `nvim/` | `~/.config/nvim` | Submodule: [my-nvim-config](https://github.com/jannabiforever/my-nvim-config) (LazyVim). |
| `rex/` | `~/.config/rex` | Rex terminal. `init.lua` holds binds/resume rules only. |
| `rex/settings.plist` | `defaults` domain `com.superlogical.rex` | Font (D2Coding), Option as Alt, etc. from Rex Settings UI. |

## Setup on a new Mac

```sh
git clone --recurse-submodules git@github.com:jannabiforever/my-dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` initializes submodules and symlinks `~/.config/nvim` → `nvim/` and `~/.config/rex` → `rex/` (an existing folder is moved to `*.bak.<time>`) and imports `rex/settings.plist` if present.

## After changing Rex Settings

```sh
~/dotfiles/scripts/rex-export-settings.sh
git -C ~/dotfiles diff
```

## Working on nvim

`nvim/` is its own repo, checked out at a detached commit after clone: run `git -C ~/dotfiles/nvim switch main` once before editing. Commit and push inside it, then record the new commit here:

```sh
cd ~/dotfiles/nvim && git commit -am "..." && git push
cd ~/dotfiles && git add nvim && git commit -m "Bump nvim" && git push
```
