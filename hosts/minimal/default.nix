# minimal — headless
{lib, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../../profiles/base.nix
    ../../modules/system/ssd.nix
    ../../modules/boot/plymouth-simpledrm.nix
  ];

  system.stateVersion = "26.11";
}
