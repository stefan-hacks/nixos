# Nix daemon settings.
{inputs, ...}: {
  nix = {
    registry.nixpkgs.flake = inputs.nixpkgs;
    nixPath = ["nixpkgs=flake:nixpkgs"];
    channel.enable = false;
    optimise.automatic = true;

    settings = {
      experimental-features = ["nix-command" "flakes"];
      warn-dirty = false;
      # Convenient for remote deploys, but equivalent to root. Drop "@wheel" to tighten.
      trusted-users = ["root"]; # a trusted user is effectively root
      min-free = 5 * 1024 * 1024 * 1024;
      max-free = 50 * 1024 * 1024 * 1024;
    };
  };
}
