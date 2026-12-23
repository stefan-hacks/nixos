# Miscellaneous tools.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    amp
    cmatrix
    figlet
    tokei
    wiper
    pomodoro
    llama-cpp
  ];
}
