# DNS through systemd-resolved.
{lib, ...}: {
  networking.nameservers = ["1.1.1.1" "9.9.9.9"];

  services.resolved = {
    enable = true;
    settings.Resolve = {
      FallbackDNS = ["1.1.1.1" "1.0.0.1" "8.8.8.8" "8.8.4.4" "9.9.9.9" "149.112.112.112"];
      # Prefer the servers above over the DNS server handed out by DHCP.
      Domains = ["~."];
      LLMNR = "no";
      MulticastDNS = "no"; # Avahi owns port 5353
    };
  };
}
