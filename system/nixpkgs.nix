# nixpkgs — enable unfree packages and provide an `unstable` package set alongside stable.
# Lets you use `pkgs.unstable.<pkg>` in any system or user (Home Manager) module
# while the system itself stays on stable nixpkgs (see the stable-and-unstable concept).
{ pkgs, inputs, ... }:
{
  # Allow "unfree" licenses (needed for steam, discord, brave, etc.).
  nixpkgs.config.allowUnfree = true;

  # niri-nix's binary cache (speeds up the niri-unstable build).
  nix.settings = {
    substituters = [ "https://niri-nix.cachix.org" ];
    trusted-public-keys = [ "niri-nix.cachix.org-1:SvFtqpDcf7Sm1SMJdby1/+Y+6f3Yt3/3PMcSTKPJNJ0=" ];
  };

  # Provide stable + unstable at once via an overlay. Usage:
  #   environment.systemPackages = [ pkgs.unstable.<newpackage> ];  (system)
  #   home.packages = [ pkgs.unstable.<pkg> ];                      (user)
  nixpkgs.overlays = [
    (final: prev: {
      unstable = import inputs.nixpkgs-unstable {
        inherit (prev.stdenv.hostPlatform) system;
        config.allowUnfree = true;
      };
    })
    # niri-nix's overlay → provides `niri-unstable` (used by system/niri.nix).
    inputs.niri-nix.overlays.niri-nix
  ];
}