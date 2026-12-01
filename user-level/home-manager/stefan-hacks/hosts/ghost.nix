# Home Manager config for host: ghost (full desktop)
{ ... }:

{
  imports = [
    ../base.nix
    ../gnome
  ];

  programs.gnome-island.enable = true;
}
