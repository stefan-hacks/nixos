# Partitioning, filesystems and recovery.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    parted
    exfatprogs
    ntfs3g
    ddrescue
  ];
}
