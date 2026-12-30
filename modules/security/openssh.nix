# SSH server. Password login is on so a fresh machine is reachable without
# pre-distributing public keys; fail2ban (modules/security/fail2ban.nix) is
# what keeps that from being a brute-force risk. Root still needs keys.
{lib, ...}: {
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = true;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "prohibit-password"; # keys only for root
      X11Forwarding = false;
    };
  };
}
