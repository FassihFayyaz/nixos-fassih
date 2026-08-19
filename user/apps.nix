# apps — user apps that don't fit the other buckets (discord, etc.).
{ pkgs, ... }:
{
  home.packages = with pkgs; [ discord ];
}