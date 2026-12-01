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

    # ── Disko (uncomment during initial install only) ──
    # Imports the disko module from nix-community/disko and the declarative
    # disk layout for this host.  Remove/comment these lines after the first
    # install — the generated hardware-configuration.nix already contains the
    # fileSystems and swapDevices that NixOS needs for day-to-day rebuilds.
    #
    # "${builtins.fetchTarball "https://github.com/nix-community/disko/archive/master.tar.gz"}/module.nix"
    # ./disko-config.nix
  ];

  networking.hostName = "server";

  # Server-specific services belong here
  # or in dedicated modules imported here.

  system.stateVersion = "26.05";
}
