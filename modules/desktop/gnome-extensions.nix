# Every shell extension enabled in dconf (Isle is installed by Home Manager).
{pkgs, ...}: {
  environment.systemPackages = with pkgs.gnomeExtensions; [
    appindicator
    quake-terminal
    steal-my-focus-window
    user-themes
  ];
}
