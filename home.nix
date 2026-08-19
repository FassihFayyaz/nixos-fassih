# user-level configuration (Home Manager): imports the user/ modules plus
# the base user packages and dotfiles that aren't covered by a user/ bucket.
{ pkgs, ... }:

{
  imports = [
    ./user/gaming.nix      # steam
    ./user/apps.nix        # discord
    ./user/browsers.nix    # brave-origin, firefox
    ./user/code.nix        # neovim/emacs, git
    ./user/multimedia.nix  # mpv, vlc
    ./user/theming.nix     # kvantum (Qt) + adw-gtk3 (GTK) + JetBrains Mono
    ./user/files.nix       # file manager (nautilus)
  ];

  home.username = "fassih";
  home.homeDirectory = "/home/fassih";
  home.stateVersion = "26.05";

  # CLI tools carried over from Fedora (not one of the user/ buckets).
  home.packages = with pkgs; [
    alacritty eza fd ripgrep fzf zoxide bat btop
  ];

  programs.bash.enable = true;
  programs.git.enable = true;

  # noctalia user-level config lives here (comes from its templates/assets).
  # xdg.configFile.noctalia = { source = ./config/noctalia; recursive = true; };
}