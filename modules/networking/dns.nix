# DNS through systemd-resolved.
{lib, ...}: {
  networking.nameservers = ["8.8.8.8" "8.8.4.4"];

  services.resolved = {
    enable = true;
    settings.Resolve = {
      FallbackDNS = ["8.8.8.8" "8.8.4.4"];
      # Prefer the servers above over the DNS server handed out by DHCP.
      Domains = ["~."];
      LLMNR = "no";
      MulticastDNS = "no"; # Avahi owns port 5353
    };
  };
}
