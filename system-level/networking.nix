# Network configuration
_: {
  networking = {
    # Configure network connections interactively with nmcli or nmtui.
    networkmanager.enable = true;

    # Explicit DNS servers — don't rely solely on router DNS which can fail.
    # systemd-resolved uses these as global DNS; per-link router DNS is still
    # consulted for local domains (.lan) thanks to resolved's smart routing.
    nameservers = [
      "1.1.1.1" # Cloudflare
      "9.9.9.9" # Quad9
    ];

    # Disable ModemManager — desktop workstation with no cellular/WWAN card
    modemmanager.enable = false;
  };

  # Avahi — network printing & file sharing, local discovery, local hostname resolution
  # Disable mDNS/LLMNR in systemd-resolved to avoid conflict with avahi-daemon.
  # Avahi already handles local name resolution; having both causes port 5353 fights.
  services = {
    avahi = {
      enable = true;
      nssmdns4 = true; # Automatically installs and configures nss-mdns for IPv4
      openFirewall = true;
    };

    mullvad-vpn = {
      enable = true;
      # 26.11+: GUI is a separate toggle; pkgs.mullvad-vpn no longer ships the daemon.
      gui.enable = true;
    };

    resolved = {
      enable = true;
      settings.Resolve = {
        FallbackDNS = [
          "1.1.1.1"
          "1.0.0.1"
          "8.8.8.8"
          "8.8.4.4"
          "9.9.9.9"
          "149.112.112.112"
        ];
        LLMNR = "no";
        MulticastDNS = "no";
      };
    };
  };

  # FIX (2026-12-02): systemd 262 cyclic transaction order with network-online.target.
  # Disabling NetworkManager-wait-online avoids the cycle during switch-to-configuration.
  systemd.services.NetworkManager-wait-online.enable = false;

  # Fix the "Invalid group-name group='netdev'" D-Bus warning.
  # This declaratively creates the netdev group that Avahi's D-Bus config expects.
  users.groups.netdev = {};
}
