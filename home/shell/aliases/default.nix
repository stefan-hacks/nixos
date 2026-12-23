# Alias groups, one file per subject.
{lib, ...}: {
  imports = [
    ./general.nix
    ./apps.nix
    ./eza.nix
    ./grc.nix
    ./system.nix
    ./systemd.nix
    ./network.nix
    ./git.nix
    ./nix.nix
    ./containers.nix
    ./kubernetes.nix
    ./infrastructure.nix
  ];
}
