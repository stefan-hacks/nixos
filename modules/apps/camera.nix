# Webcam viewer.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    guvcview
  ];
}
