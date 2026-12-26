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
    whatsie
    resources
    cine
    vlc
    shortwave
    impression
    jellyfin-media-player
    parabolic
    soundconverter
    blanket
    qbittorrent
    localsend
    gnome-connections
    cine
    impression
    resources
    _1password-cli
    _1password-gui
  ];
}
