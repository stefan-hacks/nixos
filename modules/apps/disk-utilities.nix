# Partitioning and disk image writing.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    gparted
    impression
  ];
}
