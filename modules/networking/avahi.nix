# mDNS discovery of hosts and printers.
{lib, ...}: {
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  # Avahi's D-Bus policy refers to this group.
  users.groups.netdev = {};
}
