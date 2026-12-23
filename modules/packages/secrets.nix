# Encryption and secrets tools.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    gnupg
    openssl
    age
    sops
  ];
}
