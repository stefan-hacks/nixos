# Graphical system monitor.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    resources
  ];
}
