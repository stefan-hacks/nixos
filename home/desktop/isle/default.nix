# Isle, the GNOME shell island.
{inputs, ...}: {
  imports = [
    inputs.isle.homeManagerModules.default
    ./settings.nix
    ./animation-patch.nix
  ];
}
