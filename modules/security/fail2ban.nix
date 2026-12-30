# Ban repeated failed logins. The sshd jail:
#   * 3 failures within 10 min → 1 min ban
#   * each subsequent ban doubles (factor 2), capped at 24 h
#   * overalljails means the count carries across all fail2ban jails
# Sequence with the defaults above: 1m, 2m, 4m, 8m, 16m, 32m, 64m (~1h),
# 128m (~2h), 256m (~4h), 512m (~8h), 1024m (~17h), capped at 24h.
# The combined cost makes brute-forcing the password impractical while a
# legitimate typo triggers only the initial 1-minute lockout.
{lib, ...}: {
  services.fail2ban = {
    enable = true;
    maxretry = 3;
    bantime = "1m";
    bantime-increment = {
      enable = true;
      factor = "2";
      maxtime = "24h";
      overalljails = true;
    };
    jails.sshd.settings = {
      enabled = true;
      findtime = 600; # 10 min window for the 3 failures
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
