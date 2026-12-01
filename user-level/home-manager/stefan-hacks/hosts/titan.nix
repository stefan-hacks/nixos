# Home Manager config for host: titan (full desktop)
_: {
  imports = [
    ../base.nix
    ../gnome
  ];

  programs.gnome-island.enable = true;
}
