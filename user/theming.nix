# theming — Qt (Kvantum) + GTK (adw-gtk3) + JetBrains Mono font (user-level).
# Kvantum engine on nixpkgs 26.05 = `kdePackages.qtstyleplugin-kvantum`
# (the KDE6/Qt6 engine). There is no top-level `kvantum` attr.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    kdePackages.qtstyleplugin-kvantum # Kvantum engine (Qt6/KDE6, Wayland era)
    adw-gtk3         # libadwaita-style GTK3 theme
    jetbrains-mono   # the UI/mono font (JetBrains Mono)
    # (nerdfonts.override { fonts = [ "JetBrainsMono" ]; })  # optional: Nerd Font glyphs
  ];

  # Qt via Kvantum. Verify exact option names at runtime:
  #   nix search nixpkgs kvantum
  qt = {
    enable = true;
    platformTheme.name = "kvantum";
    style.name = "kvantum";
  };

  # GTK theme: adw-gtk3 (libadwaita look on GTK3 apps).
  gtk = {
    enable = true;
    theme.name = "adw-gtk3";
    theme.package = pkgs.adw-gtk3;
  };

  # Default font family: JetBrains Mono.
  fonts.fontconfig.enable = true;
  fonts.fontconfig.defaultFonts.monospace = [ "JetBrains Mono" ];
}