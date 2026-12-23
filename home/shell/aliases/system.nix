# System inspection.
{lib, ...}: {
  programs.bash.shellAliases = {
    cpuinfo = "lscpu";
    temp = "sensors";
    topcpu = "ps -eo pid,user,%cpu,%mem,etime,comm --sort=-%cpu | head -15";
    topmem = "ps -eo pid,user,%mem,rss,etime,comm --sort=-%mem | head -15";
    grps = "groups | xargs -n1 | sort";
    lstl = "last -n 20";
    flog = "sudo lastb -n 20";
    sysg = "sysctl -a 2>/dev/null | grep -i --";
    genpass = "openssl rand -base64 32";
    genhex = "openssl rand -hex 32";
    isodate = "date -u +%Y-%m-%dT%H:%M:%SZ";
    stamp = "date +%Y%m%dT%H%M%S";
    aacls = "sudo find / -exec getfacl --skip-base {} + 2>/dev/null";
  };
}
