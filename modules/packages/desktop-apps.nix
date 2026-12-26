# Graphical applications from nixpkgs.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    kitty
    zathura
    gparted
    guvcview
    joplin-desktop
    libreoffice
    onlyoffice-desktopeditors
    discord
    element-desktop
    karere
    vlc
    shortwave
    jellyfin-media-player
    parabolic
    soundconverter
    blanket
    qbittorrent
    localsend
    gnome-connections
    _1password-cli
    _1password-gui
  ];
}
