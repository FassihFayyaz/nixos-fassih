# virtualization — libvirt/KVM (a full libvirt stack is installed on this Fedora box).
{ pkgs, ... }:
{
  virtualisation.libvirtd.enable = true;
  # VM management GUI:
  environment.systemPackages = with pkgs; [ virt-manager ];
  # Your user needs membership in the libvirt group to manage VMs:
  # users.users.fassih.extraGroups = [ "libvirtd" ];   # verify group name
}