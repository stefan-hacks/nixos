# Graphical boot splash and LUKS passphrase prompt.
{lib, ...}: {
  boot.plymouth.enable = true;
}
