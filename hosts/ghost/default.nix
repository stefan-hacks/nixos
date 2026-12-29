# ghost — HP EliteBook 845 (AMD Ryzen 7 PRO)
{lib, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../../profiles/desktop.nix
    ../../profiles/laptop.nix
    ../../modules/system/ssd.nix
    # Single-sign-on boot: type the LUKS passphrase once, GNOME auto-logs
    # in + keyring unlocks from the kernel keyring. Requires all three
    # passwords (LUKS, user, keyring) to match. See the module for caveats.
    ../../modules/desktop/gnome-autologin.nix
  ];

  networking.hostName = "ghost";

  boot = {
    # S3 deep sleep instead of s2idle (Modern Standby). The AMD BIOS exposes
    # both, and s2idle drains 5-10%/h while still tearing down WiFi — useless.
    kernelParams = [
      "mem_sleep_default=deep"
      # `quiet` is added by modules/boot/quiet-boot.nix (imported via
      # profiles/base.nix); don't duplicate it here.
      # `splash` asks the kernel to hand off to Plymouth instead of dropping
      # to text mode. (Added automatically by boot.plymouth.enable = true
      # too; listing it here keeps the intent visible.)
      # `boot_delay=0` removes the 3-second pre-splash wait Plymouth used
      # to leave for the user to hit a key on slow hardware.
      "boot_delay=0"
    ];

    # Drop the kernel's printk level so even emergency messages don't
    # overwrite the splash. Combined with `quiet` this gives Plymouth the
    # full screen from the moment KMS hands off. NixOS translates this to
    # `loglevel=0` in kernelParams (you can see it in the merged list).
    consoleLogLevel = 0;

    # Boot splash: chase animation with the cyberpunk glitch burst. Colors
    # stay the same (dark grey background, logo's native white/blue
    # gradient on the lambdas — chaseBackground = "1f1e23", no
    # chaseScheme). The glitch's own red/cyan is added on top.
    plymouth = {
      chaseTheme = "nixos-chase-glitch";
      chaseHeight = 320;
      chaseTrail = 4;
    };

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
