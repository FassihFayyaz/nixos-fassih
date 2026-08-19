# browsers — brave-origin (pulled from unstable; classic `brave` also exists) + firefox.
# Brave is installed as `brave-origin` on the current Fedora system, so use that.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    pkgs.unstable.brave-origin   # Brave Origin (from the unstable set)
    # brave                     # classic Brave Browser (stable nixpkgs) — optional
    firefox
  ];

  # Firefox user chrome can hook the noctalia firefox theme (assets ship with the
  # noctalia package):
  # programs.firefox.enable = true;   # Home Manager firefox module — verify
}