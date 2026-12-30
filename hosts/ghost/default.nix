# ghost — HP EliteBook 845 (AMD Ryzen 7 PRO)
{lib, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../../profiles/desktop.nix
    ../../profiles/laptop.nix
    ../../modules/system/ssd.nix
    ../../modules/hardware/amd-graphics.nix
    ../../modules/hardware/fingerprint.nix
    # Single-sign-on boot: type the LUKS passphrase once, GNOME auto-logs
    # in + keyring unlocks from the kernel keyring. Requires all three
    # passwords (LUKS, user, keyring) to match. See the module for caveats.
    ../../modules/desktop/gnome-autologin.nix
  ];

  boot = {
    # S3 deep sleep instead of s2idle. Only works if the firmware offers it:
    # `cat /sys/power/mem_sleep` must list "deep".
    kernelParams = ["mem_sleep_default=deep"];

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

    # Glitch variant of the chase theme (cyberpunk burst). Defaults in
    # modules/boot/plymouth.nix already match ghost's height/trail (320, 4).
    plymouth.chaseTheme = "nixos-chase-glitch";

    # Troubleshooting only — add to kernelParams if the symptom appears:
    #   "amdgpu.dcdebugmask=0x10"                  flicker/freezes (disables Panel Self Refresh)
    #   "nvme_core.default_ps_max_latency_us=0"    resume hangs (disables NVMe power saving)
  };

  system.stateVersion = "26.11";
}
