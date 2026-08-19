# niri — the Wayland compositor (replaces KDE/Plasma). Minimal, KDE-free.
# UWSM support comes from the niri-nix flake (see flake.nix) — the stock nixpkgs
# module has no `uwsm` option.
{ pkgs, inputs, ... }:
{
  imports = [
    inputs.niri-nix.nixosModules.default
  ];

  # niri-unstable (from niri-nix's overlay) — needs the overlay in nixpkgs.nix.
  programs.niri.enable = true;
  programs.niri.withUWSM = true;
  programs.niri.package = pkgs.niri-unstable;

  # Use nautilus as the xdg-desktop-portal file chooser.
  programs.niri.useNautilus = true;

  # Login/display manager is handled in ./system/sddm.nix (default session: niri).
  services.displayManager.defaultSession = "niri";

  # Some apps (browsers, Discord) need XWayland. Option name to verify:
  # programs.niri.xwayland.enable = true;
}