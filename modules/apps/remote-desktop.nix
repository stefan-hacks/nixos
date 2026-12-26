# Remote desktop client.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    gnome-connections
  ];
}
