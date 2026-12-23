# Periodic SSD TRIM.
{lib, ...}: {
  services.fstrim.enable = true;
}
