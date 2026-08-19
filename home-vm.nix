# Minimal user-level configuration for the VM (Home Manager).
# Only essentials: theming/fonts, file manager, terminal, base CLI tools.
# The full app set (gaming, browsers, editors, multimedia) lives in home.nix
# and is used by the PC — install those later once the VM is running.
{ pkgs, ... }:

{
  imports = [
    ./user/theming.nix     # kvantum (Qt) + adw-gtk3 (GTK) + JetBrains Mono
    ./user/files.nix       # file manager (nautilus)
  ];

  home.username = "fassih";
  home.homeDirectory = "/home/fassih";
  home.stateVersion = "26.05";

  # Terminal + base CLI tools.
  home.packages = with pkgs; [
    alacritty eza fd ripgrep fzf zoxide bat btop fastfetch
  ];

  programs.bash.enable = true;
  programs.git.enable = true;
}