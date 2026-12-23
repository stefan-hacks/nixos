# Mullvad VPN daemon and GUI.
{lib, ...}: {
  services.mullvad-vpn = {
    enable = true;
    gui.enable = true;
  };
}
