# Audio, video and image tools.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    ffmpeg
    jellyfin-tui
    kew
    yt-dlp
    mpv
    cava
    chafa
    imagemagick
    exiftool
    asciinema
    libva-utils
    alsa-tools
    libinput
  ];
}
