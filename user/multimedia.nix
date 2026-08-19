# multimedia — media players (carried from Fedora: mpv, vlc).
{ pkgs, ... }:
{
  home.packages = with pkgs; [ mpv vlc ];

  # Wire up default applications/file associations:
  # xdg.mime.enable = true;   # Home Manager xdg module — verify
}