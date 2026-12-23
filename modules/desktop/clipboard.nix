# Clipboard tools and history.
{
  inputs,
  pkgs,
  ...
}: {
  # GPaste must match the GNOME Shell version, and stable's is too old.
  # Use the unstable recipe, built against stable libraries.
  nixpkgs.overlays = [
    (final: _prev: {
      gpaste = final.callPackage "${inputs.nixpkgs-unstable}/pkgs/by-name/gp/gpaste/package.nix" {};
    })
  ];

  programs.gpaste.enable = true;
  environment.systemPackages = [pkgs.wl-clipboard];
}
