{lib, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../../lib/profiles/desktop.nix
    ../../system-level/power.nix
  ];

  networking.hostName = "ghost";

  boot = {
    # LUKS encrypted root — allow TRIM for SSD longevity.
    # The root device is declared in hardware-configuration.nix;
    # we only add allowDiscards here.
    initrd.luks.devices."luks-1c4a048e-611a-4b00-a010-8d7ed256deca".allowDiscards = lib.mkDefault true;

    # LUKS encrypted swap — allow TRIM.
    initrd.luks.devices."luks-c14d80da-6eb6-4b18-8bdb-e0fae8a1c7ce" = {
      device = "/dev/disk/by-uuid/c14d80da-6eb6-4b18-8bdb-e0fae8a1c7ce";
      allowDiscards = true;
    };

    # Hibernate resume from swap LUKS device.
    resumeDevice = "/dev/mapper/luks-c14d80da-6eb6-4b18-8bdb-e0fae8a1c7ce";

    # Modern initrd with systemd is the default in NixOS 26.11+
    # (scripted initrd has been removed).

    # Plymouth graphical boot splash + LUKS unlock prompt.
    # Uses the default theme (spinner) showing a lock icon for LUKS unlock.
    plymouth.enable = true;

    # Ghost host stability kernel params:
    #
    # Intel (HP EliteBook 840 G8 — Tiger Lake i5):
    #   nvme_core.default_ps_max_latency_us=0  → disables NVMe APST (prevents resume hangs)
    #   i915.enable_psr=0                    → disables Panel Self Refresh (prevents resume hangs)
    #
    # AMD (HP EliteBook 845 G8 — Ryzen 7 PRO 5850U):
    #   amd_pstate=passive                     → AMD P-State driver (modern frequency scaling)
    #   amdgpu.dcdebugmask=0x10                → disable Panel Self Refresh if resume issues occur
    kernelParams = [
      "nvme_core.default_ps_max_latency_us=0"
      "i915.enable_psr=0"
      # AMD: "amd_pstate=passive"
      # AMD: "amdgpu.dcdebugmask=0x10"
    ];
  };

  # Compressed RAM swap — reduces SSD wear and improves responsiveness
  # under memory pressure. Complementary to the existing disk swap partition
  # (still required for hibernation).
  zramSwap.enable = true;

  system.stateVersion = "26.11";
}
