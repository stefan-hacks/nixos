# Single-sign-on boot: type the LUKS passphrase once at boot and have
# GNOME auto-login + keyring-unlock without prompting again. Requires
# the LUKS passphrase and the user-account (and GNOME Login keyring)
# passwords to be identical.
#
# How it works:
#   1. Plymouth / systemd-cryptsetup prompt for the LUKS passphrase.
#   2. systemd-cryptsetup caches the passphrase in the kernel keyring
#      (the `keyring` option is on by default for systemd-cryptsetup in
#      NixOS when stage-1 systemd is enabled — which is the default in
#      NixOS 26.11; the old `boot.initrd.systemd.enable` option is gone).
#   3. GDM starts, auto-logs the configured user in.
#   4. pam_gdm reads the cached LUKS passphrase from the kernel keyring
#      and hands it to pam_gnome_keyring via `enableGnomeKeyring = true`
#      on both the `gdm` and `gdm-password` PAM services.
#
# Caveats (from the upstream docs and nixpkgs issues):
#   * All three passwords must match. If you ever changed one without
#     the others, open Passwords and Keys (Seahorse), right-click the
#     Login keyring, "Change password" → enter your LUKS passphrase.
#   * First-boot timing: disabling `getty@tty1` and `autovt@tty1`
#     prevents a known race where getty grabs tty1 before GDM and
#     auto-login never runs. (Workaround from
#     https://jdw.codeberg.page/blog/nixos-automatic-login/.)
#   * Sleep / lock: this only bypasses the initial boot login. After
#     suspend or screen lock, GNOME still asks for the password (or
#     fingerprint, if fingerprint.nix is on).
#
# Revert: comment out the import in hosts/ghost/default.nix.
{
  config,
  username,
  ...
}: {
  # Without disk encryption, autologin would hand the desktop to anyone.
  assertions = [
    {
      assertion = config.boot.initrd.luks.devices != {};
      message = "gnome-autologin.nix may only be imported by a host with LUKS encryption.";
    }
  ];

  services.displayManager.autoLogin = {
    enable = true;
    user = username;
  };

  security.pam.services.gdm.enableGnomeKeyring = true;
  security.pam.services.gdm-password.enableGnomeKeyring = true;

  # Race-condition workaround: getty/autovt must not grab tty1 before GDM.
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;
}
