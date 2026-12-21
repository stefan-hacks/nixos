# Home Manager config for host: titan (full desktop)
_: {
  imports = [
    ../base.nix
    ../gnome
  ];

  programs.isle.enable = true;
}
