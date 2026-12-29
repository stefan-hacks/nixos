# Graphical AMD workstation. Builds on base.
{
  config,
  username,
  ...
}: {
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
    ../modules/packages/ai-tools.nix
    ../modules/packages/terminal-toys.nix
    ../modules/packages/productivity.nix
  ];

  # Stylix is imported at every host (lib/mkHost.nix) so `config.lib.stylix.colors`
  # is always available. We only need its colour extraction here — `autoEnable`
  # defaults to true, which would rewrite GNOME, kitty, neovim, GTK, and a
  # dozen other apps we already configure by hand. Turn it off so this
  # profile just provides the wallpaper as the colour source.
  stylix = {
    image = ../assets/wallpapers/wallpaper36.png;
    autoEnable = false;
  };

  # Plymouth chase theme picks up Stylix colours so the boot splash matches
  # the wallpaper. The plymouth module handles the per-package build (with
  # the no-text logomark, a tighter viewBox, longer trail and smaller logo).
  boot.plymouth.chaseScheme = config.lib.stylix.colors;

  home-manager.users.${username}.imports = [../home/desktop.nix];
}
