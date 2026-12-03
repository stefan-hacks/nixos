{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
    ./sensors.nix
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

  networking.hostName = "titan";

  boot = {
    # LUKS encrypted root (shared UUID with ghost)
    initrd.luks.devices."cryptroot" = {
      device = "/dev/disk/by-uuid/8a350d7a-ce96-4ba6-938c-61b2739239f6";
      allowDiscards = true;
    };

    # Plymouth graphical boot splash + LUKS unlock prompt.
    # Uses the default theme (spinner) showing a lock icon for LUKS unlock.
    plymouth.enable = true;

    # AMD graphics (titan-specific)
    initrd.kernelModules = ["amdgpu"];
  };

  services.xserver.videoDrivers = ["amdgpu"];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      rocmPackages.clr.icd # OpenCL support for AMD
      libva-vdpau-driver
      libvdpau-va-gl
    ];
  };

  system.stateVersion = "26.11";
}
