# Ban repeated failed logins.
{lib, ...}: {
  services.fail2ban = {
    enable = true;
    maxretry = 5;
    bantime = "1h";
    bantime-increment = {
      enable = true;
      maxtime = "7d";
      overalljails = true;
    };
    jails.sshd.settings = {
      enabled = true;
      findtime = 600;
    };
  };

  systemd.services.fail2ban.serviceConfig = {
    ProtectHome = true;
    ProtectKernelModules = true;
    ProtectKernelTunables = true;
    ProtectControlGroups = true;
    RestrictRealtime = true;
    LockPersonality = true;
  };
}
