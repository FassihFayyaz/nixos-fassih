# networking — firewall, SSH, VPNs.
{ pkgs, ... }:
{
  networking.firewall.enable = true;         # default on
  # networking.firewall.allowedTCPPorts = [ 22 ];   # if you open a port

  # Remote/management (optional; enable what you use):
  # services.openssh.enable = true;
  # environment.systemPackages = with pkgs; [ tailscale ];
  # services.tailscale.enable = true;
}