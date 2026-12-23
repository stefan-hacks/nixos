# NetworkManager.
{lib, ...}: {
  networking = {
    networkmanager.enable = true;
    modemmanager.enable = false; # no WWAN hardware
  };

  # Avoids a network-online ordering cycle during switch-to-configuration.
  systemd.services.NetworkManager-wait-online.enable = false;
}
