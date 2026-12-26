# Audio and video players.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    mpv
    vlc
    cine
    shortwave
    jellyfin-media-player
    jellyfin-tui
    kew
    blanket
  ];
}
