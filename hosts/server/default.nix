# server — headless
{lib, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../../profiles/base.nix
    ../../modules/system/ssd.nix
  ];

  networking.hostName = "server";

  system.stateVersion = "26.11";
}
