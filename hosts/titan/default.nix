# titan — AMD desktop mini-PC
{lib, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../../profiles/desktop.nix
    ../../modules/system/ssd.nix
    ../../modules/hardware/amd-graphics.nix
  ];

  boot.initrd.luks.devices."cryptroot" = {
    device = "/dev/disk/by-uuid/8a350d7a-ce96-4ba6-938c-61b2739239f6";
    allowDiscards = true;
  };

  system.stateVersion = "26.11";
}
