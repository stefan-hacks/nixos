# Binary caches.
{lib, ...}: {
  nix.settings = {
    substituters = [
      "https://stefan-hacks.cachix.org"
      # Pre-built plymouth-nixos-chase (DanielTallon/nix-packages), used by
      # modules/boot/plymouth.nix.
      "https://danieltallon.cachix.org"
    ];
    trusted-public-keys = [
      "stefan-hacks.cachix.org-1:s/QqMWZxAatMwGIhkUvkvy6e9LLDaPkFyScWr/f9Pec="
      "danieltallon.cachix.org-1:SZgjnye3onVT+RjHyc4LgDAhTVCJTf+9MZnSXxANFVs="
    ];
  };
}
