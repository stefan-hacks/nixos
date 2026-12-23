# Host firewall. Services open their own ports in their own modules.
{lib, ...}: {
  networking.firewall.enable = true;
}
