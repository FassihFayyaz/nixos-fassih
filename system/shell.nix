# shell — login shell, fonts, and base environment (system-level).
{ pkgs, ... }:
{
  # Enable a login shell (pick one; verify via nix search).
  programs.zsh.enable = true;

  # Fonts — JetBrains Mono only for now (Fassih's preference).
  # The themed default font + Kvantum/GTK theming live in ../user/theming.nix.
  fonts.packages = with pkgs; [
    jetbrains-mono
    # google-noto-nastaliq-urdu-fonts   # re-add if you need Urdu text rendering
  ];

  environment.systemPackages = with pkgs; [ ];
}