# Graphical additions (cli.nix comes from the base profile).
{lib, ...}: {
  imports = [
    ./gnome
    ./desktop/isle
    ./desktop/nixdatifier.nix
    ./desktop/wallpaper.nix
    ./programs/kitty
  ];
}
