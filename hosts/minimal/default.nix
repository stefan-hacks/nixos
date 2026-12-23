# minimal — headless
_: {
  imports = [
    ./hardware-configuration.nix
    ../../profiles/base.nix
  ];

  networking.hostName = "minimal";

  system.stateVersion = "26.11";
}
