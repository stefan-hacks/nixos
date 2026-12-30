# Every host, headless included.
{username, ...}: {
  imports = [
    ../users/${username}/account.nix
    ../modules/boot/systemd-boot.nix
    ../modules/boot/quiet-boot.nix
    ../modules/boot/plymouth.nix
    ../modules/hardware/fstrim.nix
    ../modules/system/locale.nix
    ../modules/system/logrotate.nix
    ../modules/system/earlyoom.nix
    ../modules/system/journald.nix
    ../modules/boot/tmp-cleanup.nix
    ../modules/hardware/fwupd.nix
    ../modules/nix/nix-settings.nix
    ../modules/nix/binary-caches.nix
    ../modules/nix/nixpkgs.nix
    ../modules/nix/nh.nix
    ../modules/networking/networkmanager.nix
    ../modules/networking/dns.nix
    ../modules/networking/avahi.nix
    ../modules/networking/firewall.nix
    ../modules/security/openssh.nix
    ../modules/security/fail2ban.nix
    ../modules/security/audit.nix
    ../modules/security/sudo.nix
    ../modules/security/nscd-sandbox.nix
    ../modules/security/gpg-agent.nix
    ../modules/shell/grc.nix
    ../modules/shell/colour-env.nix
    ../modules/shell/fzf.nix
    ../modules/packages/core.nix
    ../modules/packages/archives.nix
    ../modules/packages/shell-tools.nix
    ../modules/packages/text-data.nix
    ../modules/packages/git.nix
    ../modules/packages/networking.nix
    ../modules/packages/monitoring.nix
    ../modules/packages/nix-tools.nix
    ../modules/packages/nix-graph.nix
    ../modules/packages/storage.nix
    ../modules/packages/secrets.nix
  ];

  home-manager.users.${username}.imports = [../home/cli.nix];
}
