# ghost — HP EliteBook 845 (AMD Ryzen 7 PRO)
{
  lib,
  username,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ../../profiles/desktop.nix
    ../../profiles/laptop.nix
  ];

  networking.hostName = "ghost";

  # Load the gitignored Evolution settings locally on this host only.
  home-manager.users.${username}.imports = lib.optional (
    builtins.pathExists "/home/${username}/.config/nixos/home/gnome/evolution.nix"
  ) "/home/${username}/.config/nixos/home/gnome/evolution.nix";

  boot = {
    # LUKS encrypted root — allow TRIM for SSD longevity.
    # The root device is declared in hardware-configuration.nix;
    # we only add allowDiscards here.
    initrd.luks.devices."luks-10f70194-f057-4d40-98f2-41bddb386b7f".allowDiscards = lib.mkDefault true;

    # LUKS encrypted swap — allow TRIM.
    initrd.luks.devices."luks-86d5d2fc-f22b-4065-b659-20292ef28041" = {
      device = "/dev/disk/by-uuid/86d5d2fc-f22b-4065-b659-20292ef28041";
      allowDiscards = true;
    };

    # Hibernate resume from swap LUKS device.
    resumeDevice = "/dev/mapper/luks-86d5d2fc-f22b-4065-b659-20292ef28041";

    # Troubleshooting only — add to kernelParams if the symptom appears:
    #   "amdgpu.dcdebugmask=0x10"                  flicker/freezes (disables Panel Self Refresh)
    #   "nvme_core.default_ps_max_latency_us=0"    resume hangs (disables NVMe power saving)
  };

  system.stateVersion = "26.11";
}
