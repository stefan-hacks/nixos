# Nix ecosystem tools.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    nix-index
    nix-tree
    nix-du
    nix-diff
    nix-init
    nix-top
    cached-nix-shell
    comma
    nix-fast-build
    nix-update
  ];
}
