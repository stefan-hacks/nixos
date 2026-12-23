# Terminal environment, used on every host.
{lib, ...}: {
  imports = [
    ./shell
    ./programs/atuin.nix
    ./programs/bat.nix
    ./programs/btop.nix
    ./programs/carapace.nix
    ./programs/fastfetch.nix
    ./programs/gh.nix
    ./programs/git
    ./programs/helix.nix
    ./programs/por-cli.nix
    ./programs/pure-vim.nix
    ./programs/starship.nix
    ./programs/tailspin.nix
    ./programs/zellij
  ];

  home.stateVersion = "26.11";
}
