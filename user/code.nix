# code — editors, language servers, git tooling (carried from Fedora: emacs, neovim plan).
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    neovim
    emacs
    nil                # nix language server
    nixpkgs-fmt        # nix formatter
    fzf ripgrep fd     # for telescope-style workflows
    lua-language-server
    nodejs
  ];
  # programs.neovim.enable = true;   # Home Manager neovim module — verify
}