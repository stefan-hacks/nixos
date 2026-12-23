# Interactive shell.
{lib, ...}: {
  imports = [
    ./environment.nix
    ./bash.nix
    ./blesh.nix
    ./fzf.nix
    ./eza.nix
    ./zoxide.nix
    ./atuin-init.nix
    ./bat-helpers.nix
    ./nix-tools.nix
    ./aliases
    ./functions/nix.nix
    ./functions/system.nix
    ./functions/git.nix
    ./functions/containers.nix
  ];
}
