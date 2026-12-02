{inputs, ...}: {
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
    inputs.steelseries-gg-linux.nixosModules.default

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
    initrd.luks.devices."cryptroot" = {
      device = "/dev/disk/by-uuid/88885349-8ff1-433e-82d6-5d62717c1cac";
      allowDiscards = true;
    };

    # Plymouth graphical boot splash + LUKS unlock prompt.
    # Uses the default theme (spinner) showing a lock icon for LUKS unlock.
    plymouth.enable = true;
  };

  system.stateVersion = "26.05";

  # SteelSeries GG for Linux (Engine, Sonar, Moments, Prism, GameSense)
  programs.steelseries-gg-linux = {
    enable = true;
    users = ["stefan-hacks"];
  };
}
