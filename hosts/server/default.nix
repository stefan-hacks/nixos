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
  ];

  networking.hostName = "server";

  # Server-specific services belong here
  # or in dedicated modules imported here.

  system.stateVersion = "26.11";
}
