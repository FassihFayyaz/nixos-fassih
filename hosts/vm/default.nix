  # VM profile — a QEMU guest (no Nvidia, own hostname).
  # NOTE: niri needs a hardware GPU, and this Nvidia-only host can't give the
  # VM one (virgl/spice-gl fail with EGL_NOT_INITIALIZED). So the VM runs sway
  # with software rendering instead; niri stays PC-only.
{ config, pkgs, inputs, ... }:

{
  # ./hardware-configuration.nix is generated per-machine (nixos-generate-config)
  # and gitignored — copy it in from the VM's /etc/nixos.
  imports = [ ../../configuration.nix ./hardware-configuration.nix ];

  networking.hostName = "nixos-vm";

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "nodev";           # UEFI (OVMF)

  # sway — Wayland compositor that runs on QXL with software rendering.
  programs.sway.enable = true;

  # Allow wlroots/sway to fall back to llvmpipe (software) rendering; otherwise
  # sway aborts because QXL has no GPU. Also ensures the env var is set before
  # sway starts (the nixpkgs sway wrapper sources these).
  programs.sway.extraSessionCommands = ''
    export WLR_RENDERER_ALLOW_SOFTWARE=1
  '';
  environment.sessionVariables.WLR_RENDERER_ALLOW_SOFTWARE = "1";

  services.displayManager.defaultSession = "sway";

  # QEMU guest tools (shared clipboard, virtiofs, graceful shutdown, ...).
  services.qemuGuest.enable = true;

  # SPICE agent — shared clipboard + drag-and-drop between host (virt-manager)
  # and guest.
  services.spice-vdagentd.enable = true;

  # SSH — lets you copy the config over with scp.
  services.openssh.enable = true;
  networking.firewall.allowedTCPPorts = [ 22 ];
}