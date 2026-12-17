# lib/profiles/desktop.nix — Common modules for desktop hosts (ghost, titan).
# Import this instead of repeating the same ~25 system-level modules.
{lib, ...}: {
  imports = [
    ../base-system.nix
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
    # ../../system-level/kanata.nix  # DISABLED — commented out, preserved for reference
    ../../system-level/virtualization.nix
    ../../system-level/printing.nix
    ../../system-level/theming.nix
    ../../system-level/flatpak.nix
    ../../system-level/epomaker.nix
    ../../system-level/nvf.nix
  ];
}
