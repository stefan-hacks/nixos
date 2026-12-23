# Web browsers.
{pkgs, ...}: {
  programs.firefox.enable = true;
  environment.systemPackages = [pkgs.chromium];
}
