# Nix package manager settings
{inputs, ...}: {
  nixpkgs.config.allowUnfree = true;

  nix = {
    # Register the flake's locked nixpkgs in the Nix registry so
    # `nix run nixpkgs#foo` uses the exact same nixpkgs revision.
    registry.nixpkgs.flake = inputs.nixpkgs;

    # Legacy nixPath for tools that still use angle-bracket syntax.
    # Points to the flake registry entry above rather than a channel.
    nixPath = ["nixpkgs=flake:nixpkgs"];

    settings = {
      auto-optimise-store = true;
      warn-dirty = false;
      trusted-users = [
        "root"
        "@wheel"
      ];

      substituters = [
        "https://stefan-hacks.cachix.org"
      ];

      trusted-public-keys = [
        "stefan-hacks.cachix.org-1:s/QqMWZxAatMwGIhkUvkvy6e9LLDaPkFyScWr/f9Pec="
      ];

      # Enable nix-command and flakes experimental features globally.
      # Even without flakes as the primary workflow, these are required by
      # modern tooling (nix search, nix-shell, nh, etc.).
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      # Cachix binary cache for faster builds
      substituters = [
        "https://cache.nixos.org"
        "https://stefan-hacks.cachix.org"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "stefan-hacks.cachix.org-1:s/QqMWZxAatMwGIhkUvkvy6e9LLDaPkFyScWr/f9Pec="
      ];
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };
}
