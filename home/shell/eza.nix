# eza.
{lib, ...}: {
  programs.eza = {
    enable = true;
    enableBashIntegration = false; # aliases live in aliases/eza.nix
  };
}
