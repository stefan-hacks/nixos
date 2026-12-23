# systemd and journal.
{lib, ...}: {
  programs.bash.shellAliases = {
    fail = "systemctl --failed";
    timers = "systemctl list-timers";
    scrit = "systemd-analyze critical-chain";
    sblame = "systemd-analyze blame | head -20";
    sctl = "sudo systemctl";
    sctu = "systemctl --user";
    scts = "sudo systemctl status";
    sctt = "sudo systemctl start";
    sctsp = "sudo systemctl stop";
    sctr = "sudo systemctl restart";
    scte = "sudo systemctl enable";
    sctsd = "sudo systemctl disable";
    sctlr = "sudo systemctl daemon-reload";
    sctls = "systemctl list-units --type=service --state=running";
    jrn = "sudo journalctl -xe";
    jrnb = "sudo journalctl -b";
    jrnu = "journalctl --user";
    jrnp = "sudo journalctl -b -p err";
  };
}
