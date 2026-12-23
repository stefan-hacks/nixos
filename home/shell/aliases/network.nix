# Networking and SSH.
{lib, ...}: {
  programs.bash.shellAliases = {
    ports = "sudo ss -tulpn";
    lsock = "sudo lsof -i -P -n";
    ipr = "ip route show";
    ip6 = "ip -6 -c a";
    iptl = "sudo iptables -L -n -v --line-numbers";
    nftl = "sudo nft list ruleset";
    pingg = "ping -c5";
    rdns = "dig +short -x";
    flushDNS = "sudo resolvectl flush-caches";
    showDNS = "resolvectl status";
    myip = "curl -s ifconfig.me";
    curl-headers = "curl -sI";
    curl-time = "curl -s -o /dev/null -w 'dns %{time_namelookup}s  connect %{time_connect}s  tls %{time_appconnect}s  total %{time_total}s\\n'";
    sslc = "openssl x509 -text -noout -in";
    sslr = "openssl s_client -connect";
    kgen = "ssh-keygen -t ed25519 -C \"$USER@$HOSTNAME\"";
    kscp = "ssh-copy-id";
    sadd = "ssh-add";
    sl = "ssh-add -l";
  };
}
