_: {
  imports = [
    ./hardware-configuration.nix
    ../../lib/base-system.nix
    ../../system-level/boot.nix
    ../../system-level/nix-settings.nix
    ../../system-level/networking.nix
    ../../system-level/locale.nix
    ../../system-level/firewall.nix
    ../../system-level/fail2ban.nix
    ../../system-level/logging.nix
    ../../system-level/maintenance.nix
    ../../system-level/programs.nix
    ../../system-level/packages.nix
    ../../system-level/hardening.nix
    ../../system-level/grc.nix
    ../../system-level/color-output.nix
    ../../system-level/fwupd.nix
    ../../system-level/bluetooth.nix
    ../../system-level/desktop.nix
    ../../system-level/audio.nix
    ../../system-level/avatar.nix
    ../../system-level/kanata.nix
    ../../system-level/virtualization.nix
    ../../system-level/printing.nix
    ../../system-level/theming.nix
    ../../system-level/flatpak.nix
    ../../system-level/nvf.nix

    # ── Disko (uncomment during initial install only) ──
    # Imports the disko module from nix-community/disko and the declarative
    # disk layout for this host.  Remove/comment these lines after the first
    # install — the generated hardware-configuration.nix already contains the
    # fileSystems and swapDevices that NixOS needs for day-to-day rebuilds.
    #
    # "${builtins.fetchTarball "https://github.com/nix-community/disko/archive/master.tar.gz"}/module.nix"
    # ./disko-config.nix
  ];

  networking.hostName = "ghost";

  boot = {
    # LUKS encrypted root
    initrd.luks.devices."luks-c14d80da-6eb6-4b18-8bdb-e0fae8a1c7ce" = {
      device = "/dev/disk/by-uuid/c14d80da-6eb6-4b18-8bdb-e0fae8a1c7ce";
      allowDiscards = true;
    };

    # Plymouth graphical boot splash + LUKS unlock prompt.
    # Uses the default theme (spinner) showing a lock icon for LUKS unlock.
    plymouth.enable = true;

    # Tiger Lake HP EliteBook 840 G8 stability: disable NVMe APST and i915 PSR
    # to prevent resume hangs from s2idle/deep sleep.
    # nvme_core.default_ps_max_latency_us=0  → disables NVMe power state transitions
    # i915.enable_psr=0                      → disables Panel Self Refresh
    # audit_backlog_limit=8192               → prevents kauditd hold queue overflow
    kernelParams = [
      "nvme_core.default_ps_max_latency_us=0"
      "i915.enable_psr=0"
      "audit_backlog_limit=8192"
    ];
  };

  system.stateVersion = "26.11";
}
