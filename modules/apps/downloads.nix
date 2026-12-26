# Downloading and torrents.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    parabolic
    qbittorrent
    yt-dlp
  ];
}
