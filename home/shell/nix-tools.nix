# Tools used by the shell helpers.
{pkgs, ...}: {
  home.packages = with pkgs; [libnotify nvd nix-output-monitor];
}
