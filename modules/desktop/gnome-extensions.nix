# Every shell extension enabled in dconf (Isle is installed by Home Manager).
{pkgs, ...}: {
  environment.systemPackages =
    (with pkgs.gnomeExtensions; [
      appindicator
      blur-my-shell
      dynamic-music-pill
      pomodoro-timer
      quake-terminal
      steal-my-focus-window
      user-themes
      vitals
    ])
    ++ [pkgs.gnome-pomodoro];

  # Vitals reads sensors through libgtop.
  environment.sessionVariables.GI_TYPELIB_PATH = ["${pkgs.libgtop}/lib/girepository-1.0"];
}
