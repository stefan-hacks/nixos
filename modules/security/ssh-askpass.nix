# Graphical SSH passphrase prompt that behaves on Wayland.
{pkgs, ...}: {
  programs.ssh = {
    enableAskPassword = true;
    askPassword = "${pkgs.lxqt.lxqt-openssh-askpass}/bin/lxqt-openssh-askpass";
  };
}
