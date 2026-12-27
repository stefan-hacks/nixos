# DNS through systemd-resolved.
#
# We deliberately do NOT set `networking.nameservers` or `services.resolved.settings.Resolve.Domains`
# to "~.". Both would force every query through a single resolver and ignore per-link DNS, which is
# what breaks Mullvad: its daemon pushes 10.64.0.1 over the WireGuard tunnel via systemd-resolved,
# and that link-specific server only takes effect when global routing is left to resolved's defaults.
# See https://discourse.nixos.org/t/connected-to-mullvadvpn-but-no-internet-connection/35803
#
# `FallbackDNS` is kept as a last-resort resolver when nothing else is configured
# (e.g., cable unplugged, before DHCP completes, or while Mullvad is reconnecting).
{lib, ...}: {
  services.resolved = {
    enable = true;
    settings.Resolve = {
      FallbackDNS = ["8.8.8.8" "8.8.4.4"];
      LLMNR = "no";
      MulticastDNS = "no"; # Avahi owns port 5353
    };
  };
}
