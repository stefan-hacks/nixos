# Graphical GNOME workstation. Builds on base and dev.
# GPU and other machine-specific hardware is imported by the host.
{username, ...}: {
  imports = [
    ./base.nix
    ./dev.nix
    ../users/${username}/avatar.nix
    ../modules/hardware/firmware.nix
    ../modules/hardware/bluetooth.nix
    ../modules/hardware/epomaker-he60.nix
    ../modules/system/zram.nix
    ../modules/desktop/gnome.nix
    ../modules/desktop/gnome-extensions.nix
    ../modules/desktop/gdm-wallpaper.nix
    ../modules/desktop/pipewire.nix
    ../modules/desktop/fonts.nix
    ../modules/desktop/browsers.nix
    ../modules/desktop/clipboard.nix
    ../modules/input/kanata/default.nix
    ../modules/input/kanata/resume.nix
    ../modules/input/resume.nix
    ../modules/networking/mullvad.nix
    ../modules/security/ssh-askpass.nix
    ../modules/services/printing.nix
    ../modules/packages/wireshark.nix
    ../modules/desktop/terminal.nix
    ../modules/apps/office.nix
    ../modules/apps/communication.nix
    ../modules/apps/media-players.nix
    ../modules/apps/downloads.nix
    ../modules/apps/disk-utilities.nix
    ../modules/apps/system-monitor.nix
    ../modules/apps/camera.nix
    ../modules/apps/remote-desktop.nix
    ../modules/apps/onepassword.nix
    ../modules/apps/localsend.nix
    ../modules/packages/media-processing.nix
    ../modules/packages/hardware-diagnostics.nix
    ../modules/packages/terminal-toys.nix
    ../modules/packages/productivity.nix
  ];

  home-manager.users.${username}.imports = [../home/desktop.nix];
}
