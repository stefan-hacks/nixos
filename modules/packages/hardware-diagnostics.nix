# Video, audio and input device diagnostics.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    libva-utils
    alsa-tools
    libinput
  ];
}
