# Fassih's NixOS

Declarative, KDE-free NixOS with **niri** (compositor) + **noctalia** (Wayland
desktop shell), built from scratch with Flakes + Home Manager.

## Layout

- `flake.nix` — inputs + flake outputs; `mkSystem` builds each host from `hosts/`.
- `hosts/` — per-machine profiles (all share `configuration.nix` + `home.nix`)
  - `pc/default.nix` — physical desktop: hostname, GRUB + os-prober, Nvidia GPU
  - `vm/default.nix` — QEMU guest: own hostname, GRUB, `qemu-guest-agent`, no Nvidia
- `configuration.nix` — shared system base (imports `system/`, user account, stateVersion).
- `home.nix` — shared Home Manager base (imports `user/`, base CLI packages, dotfiles).
- `system/` — **NixOS** modules (system-level)
  - `sddm.nix` — display manager / login screen
  - `niri.nix` — compositor (Wayland)
  - `shell.nix` — login shell + fonts + base environment
  - `audio.nix` — PipeWire + EasyEffects (mic/audio effects)
  - `noctalia.nix` — the noctalia desktop shell (packaged/overlayed here)
  - `hardware.nix` — CPU microcode, OpenGL/firmware (GPU drivers live per-host in `hosts/`)
  - `networking.nix` — firewall, ssh, tailscale
  - `virtualization.nix` — libvirt/KVM
  - `services.nix` — bluetooth, printing, power profiles
  - `i18n.nix` — locale + keyboard layout
  - `nixpkgs.nix` — unfree packages + `unstable` (stable & unstable together)
- `user/` — **Home Manager** modules (user-level)
  - `gaming.nix` — steam (+mangohud/gamemode)
  - `apps.nix` — discord
  - `browsers.nix` — brave-origin (unstable), firefox
  - `code.nix` — neovim/emacs, git, language servers
  - `multimedia.nix` — mpv, vlc
  - `theming.nix` — Kvantum (Qt) + adw-gtk3 (GTK) + JetBrains Mono default font
    (Kvantum engine = `kdePackages.qtstyleplugin-kvantum` on 26.05)

`hardware-configuration.nix` is auto-generated per machine and gitignored — do not
commit it (your flake reproduce step must point its import back to `/etc/nixos`).

## Usage

Learn in a VM first. In the VM after install:

```sh
# from this folder
sudo nixos-rebuild switch --flake .#pc    # physical machine
sudo nixos-rebuild switch --flake .#vm    # QEMU guest
```

## Stable + unstable packages

The system rebuilds from **stable** nixpkgs (`nixos-26.05`), but every module can
use **unstable** packages too. In any `system/*` or `user/*` module:

```nix
environment.systemPackages = with pkgs; [ pkgs.unstable.spotify ];   # system
home.packages = with pkgs; [ pkgs.unstable.foo ];                    # user
```

Bleeding-edge things you specifically want can go unstable; everything else stays
stable. (Approach based on LibrePhoenix's stable/unstable pattern.)

## Audio (mic)

**EasyEffects** is installed (system/audio.nix) for real-time EQ/compression/noise
reduction — use its Input (microphone) tab to fix mic audio after first boot.

Carry-over from Fedora (observed 2026-08-17): alacritty, eza, fd, fzf, ripgrep,
zoxide, bat, btop, **brave-origin**, discord, steam, firefox, mpv, vlc, emacs;
fonts **JetBrains Mono only** for now (Kvantum Qt + adw-gtk3 GTK theming); Nvidia +
Secure Boot.

## To confirm before building

- `nix search nixpkgs niri` — exact niri module options (guides only cover Hyprland);
  also whether niri exposes a session sddm can default to (`defaultSession = "niri"`).
- `nix search nixpkgs noctalia` — whether noctalia is packaged; otherwise enable the
  flake input + overlay in `system/noctalia.nix`.
- sddm theme + Wayland backend options; libvirt group name (`libvirtd`);
  nvidia options in `system/hardware.nix`.
