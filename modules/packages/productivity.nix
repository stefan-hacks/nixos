# Code statistics, disk cleanup and focus timer.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    tokei
    wiper
  ];
}
