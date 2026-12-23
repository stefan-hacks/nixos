# Binary caches.
{lib, ...}: {
  nix.settings = {
    substituters = ["https://stefan-hacks.cachix.org"];
    trusted-public-keys = ["stefan-hacks.cachix.org-1:s/QqMWZxAatMwGIhkUvkvy6e9LLDaPkFyScWr/f9Pec="];
  };
}
