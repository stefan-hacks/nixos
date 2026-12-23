# Graphical additions (cli.nix comes from the base profile).
_: {
  imports = [
    ./gnome
    ./desktop/isle
    ./desktop/nixdatifier.nix
    ./desktop/wallpaper.nix
    ./programs/kitty
  ];
}
