# PC profile — the physical desktop machine (Nvidia GPU, dual-boot).
{ config, pkgs, inputs, ... }:

{
  # ./hardware-configuration.nix is generated per-machine (nixos-generate-config)
  # and gitignored — copy it in from the PC's /etc/nixos.
  imports = [
    ../../configuration.nix
    ../../system/niri.nix      # compositor (Wayland) + UWSM — needs the PC's real GPU
    ../../system/audio.nix         # PipeWire + EasyEffects
    ../../system/noctalia.nix      # noctalia desktop shell
    ../../system/virtualization.nix # libvirt/KVM
    ../../system/services.nix      # bluetooth, printing, power profiles
    ./hardware-configuration.nix
  ];

  networking.hostName = "nixos-fassih";

  # GRUB + os-prober (detects other OSes on this dual-boot machine).
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "nodev";           # UEFI (ESP on the PC's disk)
  boot.loader.grub.useOSProber = true;

  # Nvidia GPU (signed via MOK — see the fedora-setup session).
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;
}