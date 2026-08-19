# audio — PipeWire + EasyEffects (mic/audio effects).
{ pkgs, ... }:
{
  # Day-to-day audio on NixOS.
  services.pipewire = {
    enable = true;
    pulse.enable = true;      # PulseAudio compatibility
    wireplumber.enable = true;
  };

  # EasyEffects — Fassih's important one: real-time EQ/compression/noise
  # reduction for headphones, speakers, and especially the MICROPHONE.
  environment.systemPackages = with pkgs; [ easyeffects ];
}