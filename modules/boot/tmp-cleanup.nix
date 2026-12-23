# Empty /tmp on every boot.
{lib, ...}: {
  boot.tmp.cleanOnBoot = true;
}
