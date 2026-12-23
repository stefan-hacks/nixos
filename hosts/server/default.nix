# server — headless
{lib, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../../profiles/base.nix
  ];

  networking.hostName = "server";

  system.stateVersion = "26.11";
}
