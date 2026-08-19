# noctalia — the Wayland desktop shell (github.com/noctalia-dev/noctalia).
# On Fedora it is a COPR "-git" build (5.0.0, commit cd06851). It is NOT known
# to be in nixpkgs stable, so this module is where you add it.
{ pkgs, inputs, ... }:
{
  # Option A — only if noctalia is already in nixpkgs:
  #   nix search nixpkgs noctalia
  # environment.systemPackages = with pkgs; [ noctalia ];

  # Option B — package from its flake input via an overlay:
  # imports = [ inputs.noctalia.nixosModules.default ];  # if the repo ships modules
  # nixpkgs.overlays = [ (final: prev: {
  #   noctalia = inputs.noctalia.packages.${pkgs.system}.default;
  # }) ];

  # noctalia ships app assets (firefox theme, sounds, fonts, templates) under
  # /usr/share/noctalia on Fedora; on NixOS they come from the derivation.
  # Its user config is managed in home.nix / user/ modules.
}