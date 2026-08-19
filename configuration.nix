# Shared system-level base: imports the CORE system modules that every host needs.
# Heavier modules (audio, virtualization, services, noctalia) are added per-host
# in hosts/<host>/default.nix. Per-host bits (hostname, boot loader, GPU) too.
{ config, pkgs, inputs, ... }:

{
  imports = [
    # niri is PC-only (needs a real GPU; the VM uses sway + software rendering).
    ./system/sddm.nix         # display manager / login screen
    ./system/shell.nix        # login shell + fonts + base environment
    ./system/hardware.nix     # CPU microcode, OpenGL, firmware
    ./system/networking.nix   # firewall, ssh, vpn
    ./system/i18n.nix         # locale + keyboard
    ./system/nixpkgs.nix      # unfree pkgs + `unstable` package set
  ];

  networking.networkmanager.enable = true;
  system.stateVersion = "26.05";

  users.users.fassih = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  environment.systemPackages = with pkgs; [ git ];
}
