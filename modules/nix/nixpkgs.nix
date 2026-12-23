# nixpkgs package set policy.
{lib, ...}: {
  nixpkgs.config.allowUnfree = true;
}
