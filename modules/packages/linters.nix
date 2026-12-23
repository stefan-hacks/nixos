# Code linters.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    clippy
    shellcheck
    statix
    deadnix
    yamllint
    markdownlint-cli
    markdownlint-cli2
    ansible-lint
  ];
}
