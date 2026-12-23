# GnuPG agent, also serving SSH keys.
{lib, ...}: {
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
}
