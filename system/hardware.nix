# hardware — shared CPU microcode / OpenGL config.
# Per-host GPU driver config lives in hosts/<host>/default.nix (e.g. Nvidia on
# the PC, none on the VM).
{ pkgs, ... }:
{
  # Redistributable firmware + CPU microcode (added automatically for Intel/AMD;
  # enable for non-free firmware like some NICs/GPUs):
  # hardware.enableRedistributableFirmware = true;

  # OpenGL / VA-API (shared: the VM uses virtio-gpu, the PC uses Nvidia).
  hardware.graphics.enable = true;
}