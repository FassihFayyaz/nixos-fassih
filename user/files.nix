# files — file manager (nautilus). niri's `useNautilus` (system/niri.nix)
# uses it as the xdg-desktop-portal file chooser as well.
{ pkgs, ... }:
{
  home.packages = with pkgs; [ nautilus ];
}