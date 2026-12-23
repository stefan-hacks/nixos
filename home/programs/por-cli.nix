# por-cli from its flake.
{inputs, ...}: {
  imports = [inputs.por-cli.homeManagerModules.default];

  programs.por-cli.enable = true;
}
