# Clipboard tools and history.
{pkgs, ...}: {
  programs.gpaste.enable = true;
  environment.systemPackages = [pkgs.wl-clipboard];
}
