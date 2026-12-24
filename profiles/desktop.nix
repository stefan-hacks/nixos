# Graphical AMD workstation. Builds on base.
{username, ...}: {
  imports = [
    ./base.nix
    ../users/stefan-hacks/avatar.nix
    ../modules/boot/plymouth.nix
    ../modules/hardware/amd-graphics.nix
    ../modules/hardware/firmware.nix
    ../modules/hardware/bluetooth.nix
    ../modules/hardware/fstrim.nix
    ../modules/hardware/fprintd-ghost.nix
    ../modules/hardware/epomaker-he60.nix
    ../modules/system/zram.nix
    ../modules/desktop/gnome.nix
    ../modules/desktop/gnome-extensions.nix
    ../modules/desktop/gdm-wallpaper.nix
    ../modules/desktop/pipewire.nix
    ../modules/desktop/fonts.nix
    ../modules/desktop/browsers.nix
    ../modules/desktop/clipboard.nix
    ../modules/desktop/flatpak.nix
    ../modules/input/kanata/default.nix
    ../modules/input/kanata/resume.nix
    ../modules/editors/neovim/default.nix
    ../modules/networking/mullvad.nix
    ../modules/security/ssh-askpass.nix
    ../modules/services/printing.nix
    ../modules/virtualisation/libvirt.nix
    ../modules/virtualisation/libvirt-default-network.nix
    ../modules/packages/language-servers.nix
    ../modules/packages/formatters.nix
    ../modules/packages/linters.nix
    ../modules/packages/infrastructure.nix
    ../modules/packages/desktop-apps.nix
    ../modules/packages/wireshark.nix
    ../modules/packages/media.nix
    ../modules/packages/extras.nix
  ];

  home-manager.users.${username}.imports = [../home/desktop.nix];
}
