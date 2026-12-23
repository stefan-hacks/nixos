# GnuPG agent, also serving SSH keys.
_: {
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
}
