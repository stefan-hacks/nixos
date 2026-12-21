# Home Manager config for host: ghost (full desktop)
_: {
  imports = [
    ../base.nix
    ../gnome
  ];

  programs.isle.enable = true;
}
