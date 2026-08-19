# sddm — display manager / login screen (the DM used on Fedora).
# NOTE: sddm is only the login screen; it does not pull in the KDE desktop.
{ pkgs, ... }:
{
  services.displayManager.sddm.enable = true;

  # Wayland backend (no X server in this setup — niri is Wayland-only).
  services.displayManager.sddm.wayland.enable = true;

  # Default session to start. niri registers a session; if its session name
  # differs at runtime, set it here:
  # services.displayManager.defaultSession = "niri";

  # Optional auto-login (skip the sddm password screen):
  # services.displayManager.autoLogin = {
  #   enable = true;
  #   user = "fassih";
  # };

  # Theme. "Leave default for now"; available themes are under
  #   nix search nixpkgs sddm
  # services.displayManager.sddm.theme = "sugar-candy";
}