# Linux audit daemon and rules.
_: {
  security = {
    auditd.enable = true;
    audit = {
      enable = true;
      backlogLimit = 8192;
      rules = [
        "-a always,exit -F arch=b64 -S setuid -S setgid -k privilege-escalation"
        "-w /etc/ -p wa -k etc-modifications"
        "-w /etc/ssh/ -p wa -k ssh-key-access"
      ];
    };
  };
}
