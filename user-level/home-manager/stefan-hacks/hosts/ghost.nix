# Home Manager config for host: ghost (full desktop)
_: {
  imports = [
    ../base.nix
    ../gnome
  ];

  programs.gnome-island.enable = true;
}
