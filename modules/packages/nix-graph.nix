# Dependency graph viewer from a flake input.
{
  inputs,
  pkgs,
  ...
}: {
  environment.systemPackages = [inputs.nix-graph.packages.${pkgs.stdenv.hostPlatform.system}.default];
}
