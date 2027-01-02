# Sway dotfiles for NixOS 

My personal NixOS + Home Manager flake with Sway in Catppuccin Mocha colorscheme.

## What's inside

| Role         | Program      |
|--------------|--------------|
| Compositor   | sway         |
| Bar          | waybar       |
| Terminal     | foot         |
| Launcher     | fuzzel       |
| Notification | mako         |
| Editor       | helix        |
| File Manager | thunar, yazi |
| Idle         | swayidle     |
| Lock         | swaylock     |
| Greeter      | tuigreet     |
| Boot         | limine       |
| Kernel       | linux-zen    |

## Screenshots
<img src="assets/screenshot1.png" alt="screenshot1">
<img src="assets/screenshot2.png" alt="screenshot2">

## Flake layout

```
.
├── assets
│   ├── screenshot1.png
│   └── screenshot2.png
├── home
│   ├── modules
│   │   ├── btop.nix
│   │   ├── cava.nix
│   │   ├── cmus.nix
│   │   ├── default.nix
│   │   ├── eza.nix
│   │   ├── firefox.nix
│   │   ├── foot.nix
│   │   ├── fuzzel.nix
│   │   ├── fzf.nix
│   │   ├── git.nix
│   │   ├── helix.nix
│   │   ├── imv.nix
│   │   ├── lazygit.nix
│   │   ├── mako.nix
│   │   ├── mpv.nix
│   │   ├── nh.nix
│   │   ├── sway.nix
│   │   ├── theming.nix
│   │   ├── waybar.nix
│   │   ├── yazi.nix
│   │   ├── zathura.nix
│   │   └── zsh.nix
│   ├── home.nix
│   ├── packages.nix
│   └── wallpaper.jpg
├── system
│   ├── modules
│   │   ├── audio.nix
│   │   ├── boot.nix
│   │   ├── console.nix
│   │   ├── dconf.nix
│   │   ├── default.nix
│   │   ├── graphics.nix
│   │   ├── greetd.nix
│   │   ├── locales.nix
│   │   ├── network.nix
│   │   ├── nix.nix
│   │   ├── portal.nix
│   │   ├── security.nix
│   │   ├── services.nix
│   │   ├── timezone.nix
│   │   ├── user.nix
│   │   └── zram.nix
│   ├── configuration.nix
│   └── hardware-configuration.nix
├── flake.lock
├── flake.nix
├── LICENSE
└── README.md
```

## Installation

Follow these steps to install:
1. **Install NixOS**: Check the official guide for this.
2. **Install temprorarily git**:
```
nix-shell -p git
```
3. **Clone this repository**:
```
git clone https://github.com/mista014/dotfiles.git ~/nixos
```
4. **Specify your username**: edit username in `flake.nix`, `system/modules/user.nix` and `home/home.nix`.
5. **Put your `hardware-configuration.nix`** in:
```
sudo cp /etc/nixos/hardware-configuration.nix ~/nixos/system/
```
6. **Rebuild**:
```
cd ~/nixos
git add .
sudo nixos-rebuild switch --flake .#nixos
```
Then reboot and enjoy your new system!

## Updating

```
nh os switch          # apply changes
nh os switch --update # update flake inputs and apply
```

## License

[GPL-3.0](LICENSE)
