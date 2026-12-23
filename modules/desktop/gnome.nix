# GNOME on Wayland with GDM.
{pkgs, ...}: {
  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
    xserver.xkb.layout = "us";
  };
  programs.dconf.enable = true;

  environment.systemPackages = with pkgs; [
    gnome-tweaks
    gnome-themes-extra
    adw-gtk3
    gnome-firmware
    gjs
  ];
}
