# nh helper and scheduled garbage collection.
{username, ...}: {
  programs.nh = {
    enable = true;
    flake = "/home/${username}/.config/nixos";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep 5 --keep-since 7d";
    };
  };
}
