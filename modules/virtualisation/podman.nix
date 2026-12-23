# Podman engine and tooling.
{
  pkgs,
  username,
  ...
}: {
  virtualisation = {
    containers.enable = true;
    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };
  users.users.${username}.extraGroups = ["podman"];

  environment.systemPackages = with pkgs; [
    podman-tui
    podman-compose
    buildah
    skopeo
  ];
}
