# Audio, video and image conversion and capture.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    ffmpeg
    imagemagick
    exiftool
    chafa
    cava
    asciinema
    soundconverter
  ];
}
