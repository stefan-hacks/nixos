# ghost — HP EliteBook 845 (AMD Ryzen 7 PRO)
{lib, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../../profiles/desktop.nix
    ../../profiles/laptop.nix
  ];

  networking.hostName = "ghost";

  boot = {
    # LUKS encrypted root — allow TRIM for SSD longevity.
    # The root device is declared in hardware-configuration.nix;
    # we only add allowDiscards here.
    initrd.luks.devices."luks-4e08630c-c58f-440f-a208-db12dfebca73".allowDiscards = lib.mkDefault true;

    # LUKS encrypted swap — allow TRIM.
    initrd.luks.devices."luks-fb0bbb77-5c5d-4f84-9a9f-a7a6eab311dd" = {
      device = "/dev/disk/by-uuid/fb0bbb77-5c5d-4f84-9a9f-a7a6eab311dd";
      allowDiscards = true;
    };

    # Hibernate resume from swap LUKS device.
    resumeDevice = "/dev/mapper/luks-fb0bbb77-5c5d-4f84-9a9f-a7a6eab311dd";

    # Troubleshooting only — add to kernelParams if the symptom appears:
    #   "amdgpu.dcdebugmask=0x10"                  flicker/freezes (disables Panel Self Refresh)
    #   "nvme_core.default_ps_max_latency_us=0"    resume hangs (disables NVMe power saving)
  };

  system.stateVersion = "26.11";
}
