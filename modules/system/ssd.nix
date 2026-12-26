# Reduce SSD metadata writes.
{lib, ...}: {
  fileSystems."/".options = lib.mkAfter ["noatime"];
}
