# services — background daemons.
{ pkgs, ... }:
{
  # Bluetooth (GUI manager):
  # services.blueman.enable = true;
  hardware.bluetooth.enable = true;

  # Printing (CUPS):
  services.printing.enable = true;

  # power-profiles-daemon was installed on Fedora:
  services.power-profiles-daemon.enable = true;

  # DBus (normally enabled automatically; make sure nothing duplicates it):
  # services.dbus.enable = true;
}