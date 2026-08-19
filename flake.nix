# Fassih's NixOS — niri (compositor) + noctalia (shell), KDE-free.
{
  description = "Fassih's NixOS: niri + noctalia";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # niri-nix provides UWSM support for niri (not in the stock nixpkgs module).
    niri-nix.url = "git+https://codeberg.org/estera/niri-nix";
    niri-nix.inputs.nixpkgs.follows = "nixpkgs";

    # noctalia is a Wayland desktop shell: https://github.com/noctalia-dev/noctalia
    # On Fedora it's a COPR "-git" build (missing from stable), so it may need an
    # input like this (if not already in nixpkgs — check `nix search nixpkgs noctalia`):
    # noctalia = {
    #   url = "github:noctalia-dev/noctalia";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, niri-nix, ... }@inputs: let
    # Build a system from a host profile under hosts/<host>/default.nix.
    # All hosts share ./configuration.nix (system/) and ./home.nix (user/).
    mkSystem = host: nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      # specialArgs lets system/ and user/ modules read inputs.*
      # (e.g. inputs.noctalia, inputs.nixpkgs-unstable)
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/${host}/default.nix
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            # The VM uses a minimal user config (home-vm.nix); the PC uses the
            # full app set (home.nix).
            users.fassih = import (if host == "vm" then ./home-vm.nix else ./home.nix);
          };
        }
      ];
    };
  in {
    nixosConfigurations.pc = mkSystem "pc";
    nixosConfigurations.vm = mkSystem "vm";
  };
}
