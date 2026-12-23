# Linux audit daemon and rules.
{lib, ...}: {
  security = {
    auditd.enable = true;
    audit = {
      enable = true;
      backlogLimit = 8192;
      rules = [
        "-w /etc/ -p wa -k etc-modifications"
        "-w /etc/ssh/ -p wa -k ssh-key-access"
      ];
    };
  };
}
