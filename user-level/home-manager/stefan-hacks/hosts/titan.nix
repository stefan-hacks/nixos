# Home Manager config for host: titan (full desktop)
{ ... }:

{
  imports = [
    ../base.nix
    ../gnome
  ];

  programs.gnome-island.enable = true;
}
