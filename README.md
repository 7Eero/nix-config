# nix-config

Modular Flake-based Home Manager and system configuration for Arch Linux and NixOS.

---

## Repository Structure

```text
~/.config/nix-config/
├── flake.nix
├── flake.lock
├── dotfiles/                       # Raw dotfiles symlinked by Home Manager
│   ├── DankMaterialShell/
│   │   └── settings.json
│   ├── easyeffects/
│   ├── fastfetch/
│   ├── Kvantum/
│   └── niri/
│       └── config.kdl
├── modules/
│   ├── theme/
│   │   └── stylix.nix              # Stylix theming across shell, apps, and desktop
│   └── home/
│       ├── core/                   # Base configuration shared across all hosts
│       │   ├── default.nix         # User identity, state version, unfree config
│       │   ├── packages.nix        # Core CLI utilities (ripgrep, eza, btop, fzf, etc.)
│       │   ├── session.nix         # Environment variables & systemd login service
│       │   ├── git.nix
│       │   ├── jj.nix              # Jujutsu VCS integration
│       │   ├── btop.nix
│       │   └── fastfetch.nix
│       ├── shell/
│       │   ├── default.nix
│       │   ├── zsh.nix             # Zsh prompt (git status, jj fallback), aliases, plugins, fzf
│       │   ├── bash.nix            # Bash interactive fallback to Zsh
│       │   └── direnv.nix
│       ├── terminal/
│       │   └── alacritty.nix
│       ├── gaming/
│       │   ├── default.nix
│       │   ├── mangohud.nix
│       │   ├── steam.nix           # Steam, Gamescope, Gamemode, & Protontricks
│       │   ├── launchers.nix       # Lutris, Prism Launcher, RuneLite, Wine, Piper
│       │   └── emulators.nix       # RetroArch & RPCS3
│       └── desktop/
│           ├── default.nix
│           ├── niri.nix            # Niri compositor config & DankMaterialShell setup
│           ├── hypr.nix            # Hyprland setup (present but not imported)
│           ├── audio.nix           # EasyEffects presets and daemon service
│           ├── media.nix           # MPV configuration
│           └── apps/
│               ├── default.nix
│               ├── browsers.nix    # Firefox, Brave Origin, Tor Browser
│               ├── communication.nix # Vesktop & Thunderbird (Signal, Element, Cinny, Zoom commented out)
│               ├── multimedia.nix  # OBS Studio (PipeWire), Spotify, Kdenlive, Audacity, Komikku
│               ├── productivity.nix # Obsidian, Zotero, OnlyOffice, KeePassXC, Nextcloud, Thunar
│               ├── development.nix # VS Code, Antigravity IDE, AppImage runner, nixd
│               ├── zed.nix           # Zed editor
│               ├── llm-agents.nix    # LLM agent CLIs via llm-agents.nix
│               └── kdeconnect.nix    # KDE Connect
└── hosts/
    ├── arch/
    │   └── default.nix             # Arch Linux profile (genericLinux, nh helper)
    ├── nixos-btw/
    │   ├── default.nix             # NixOS Laptop Home Manager profile (Core + Desktop + Gaming)
    │   └── system/
    │       ├── configuration.nix   # NixOS Laptop system configuration
    │       └── hardware-configuration.nix
    └── nixos/
        ├── default.nix             # NixOS Desktop Home Manager profile
        └── system/
            ├── configuration.nix   # NixOS Desktop system configuration
            └── hardware-configuration.nix
```

---

## Setup

### 1. Enable Flakes
```bash
mkdir -p ~/.config/nix
echo "experimental-features = nix-command flakes" >> ~/.config/nix/nix.conf
```

### 2. Arch Linux (Home Manager standalone)
```bash
nix-shell -p git home-manager
git clone https://github.com/7Eero/nix-config.git ~/.config/nix-config
home-manager switch --flake ~/.config/nix-config#eero@archlinux
```

### 3. Fresh NixOS Install
```bash
nix-shell -p git
git clone https://github.com/7Eero/nix-config.git ~/.config/nix-config && cd ~/.config/nix-config
cp /etc/nixos/hardware-configuration.nix hosts/nixos/system/
git add hosts/nixos/system/hardware-configuration.nix
sudo nixos-rebuild switch --flake .#nixos
```

---

## Usage

### Apply Configurations

```bash
# NixOS System Rebuild
sudo nixos-rebuild switch --flake ~/.config/nix-config

# Home Manager on NixOS
home-manager switch --flake ~/.config/nix-config#eero@nixos

# Home Manager on Arch Linux (or via nh)
home-manager switch --flake ~/.config/nix-config#eero@archlinux
nh home switch
```

### Maintenance

```bash
nix flake check --no-build       
nix flake update
systemctl --user status home-manager-ensure.service
```