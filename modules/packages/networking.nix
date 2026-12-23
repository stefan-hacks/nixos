# Network clients and diagnostics.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    inetutils
    dnsutils
    nmap
    traceroute
    tcpdump
    openssh
    lazyssh
    termscp
    socat
    netcat
    whois
    doggo
    ethtool
    iperf3
    xh
    wtfis
    netfetch
    netdiscover
    arp-scan
    bandwhich
    iftop
    nethogs
  ];
  programs.mtr.enable = true;
}
