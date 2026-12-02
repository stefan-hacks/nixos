# Network configuration
_: {
  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Avahi — network printing & file sharing, local discovery, local hostname resolution
  services.avahi = {
    enable = true;
    nssmdns4 = true; # Automatically installs and configures nss-mdns for IPv4
    openFirewall = true;
  };

  services.mullvad-vpn.enable = true;

  # FIX (2026-12-02): systemd 262 can create cyclic transaction orders with
  # network-online.target when NetworkManager-wait-online is active.
  # Disabling it avoids the "Transaction order is cyclic" error during switch.
  systemd.services.NetworkManager-wait-online.enable = false;

  # FIX (2026-12-01): Delay mullvad-daemon startup until network is online.
  # mullvad-daemon starts before NetworkManager has fully established connectivity
  # after boot/wake, causing "Cannot reach the API" error spam. The daemon retries
  # automatically, but this ordering eliminates the noise.
  # To revert: remove this systemd.services block.
  systemd.services.mullvad-daemon = {
    after = ["network-online.target"];
    wants = ["network-online.target"];
  };

  # Disable ModemManager — desktop workstation with no cellular/WWAN card
  networking.modemmanager.enable = false;

  # Fix the "Invalid group-name group='netdev'" D-Bus warning.
  # This declaratively creates the netdev group that Avahi's D-Bus config expects.
  users.groups.netdev = {};
}
