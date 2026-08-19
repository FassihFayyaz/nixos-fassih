# user/category buckets (Home Manager scope). Adjust package lists to taste;
# verify package/option names with `nix search nixpkgs <name>`.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    steam
    steam-run                # optional: run non-Steam Linux games/proton
    mangohud                 # performance overlay (works with most games)
    gamemode                 # optional: CPU governor boost while gaming
  ];
  # Controller/device support is usually a system-level concern (see system/audio
  # and niri modules); add `gamepad` support in configuration if needed.
}