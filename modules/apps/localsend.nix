# LocalSend, including the firewall port it receives on.
_: {
  programs.localsend = {
    enable = true;
    openFirewall = true;
  };
}
