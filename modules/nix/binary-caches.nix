# Binary caches.
{lib, ...}: {
  nix.settings = {
    substituters = [
      "https://stefan-hacks.cachix.org"
      # Pre-built plymouth-nixos-chase (DanielTallon/nix-packages), used by
      # modules/boot/plymouth.nix.
      "https://danieltallon.cachix.org"
      # Stylix base images + templates (modules/boot/plymouth.nix imports
      # stylix/nixosModules/stylix only to read `config.lib.stylix.colors`).
      "https://nix-community.cachix.org"
    ];
    trusted-public-keys = [
      "stefan-hacks.cachix.org-1:s/QqMWZxAatMwGIhkUvkvy6e9LLDaPkFyScWr/f9Pec="
      "danieltallon.cachix.org-1:SZgjnye3onVT+RjHyc4LgDAhTVCJTf+9MZnSXxANFVs="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };
}
