# Chat applications.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    discord
    element-desktop
    whatsie
  ];
}
