# Desktop wallpaper from the repo (overrides the machine-specific path in the dconf dump).
{lib, ...}: let
  uri = "file://${../../assets/wallpapers/wallpaper36.png}";
in {
  dconf.settings = {
    "org/gnome/desktop/background" = {
      picture-uri = lib.mkForce uri;
      picture-uri-dark = lib.mkForce uri;
    };
    "org/gnome/desktop/screensaver".picture-uri = lib.mkForce uri;
  };
}
