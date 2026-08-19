# i18n — locale + keyboard layout (set to your region/layout).
{ ... }:
{
  i18n.defaultLocale = "en_US.UTF-8";       # adjust to your locale, e.g. ur_PK if preferred
  console.keyMap = "us";                    # your keyboard layout
  services.xserver.xkb.layout = "us";       # X/Wayland layout reference
}