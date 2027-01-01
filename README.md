# Configurations
---

> Notes...

## Requirements
---
```bash
git clone git@github.com:folke/lazy.nvim
sudo dnf install uv
uv tool install ty@latest
cargo install --locked tree-sitter-cli
```

## Toggling mousepad on gnome for convenience
---
```bash
gsettings set org.gnome.desktop.peripherals.touchpad disabled
```
```bash
gsettings set org.gnome.desktop.peripherals.touchpad enabled
```

## Clearing caches
---
```bash
rm -fr ~/.local/share/nvim
rm -fr ~/.local/state/nvim
rm -fr ~/.cache/nvim
```

## In case Ptyxis becomes intransparent...
...substitute output of:
```bash
dconf read /org/gnome/Ptyxis/default-profile-uuid
```
into 
```bash
dconf write /org/gnome/Ptyxis/Profiles/SUBSTITUTIONTARGET/opacity 0.75
```

