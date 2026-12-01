# lib/base-system.nix — Base user account shared by all hosts.
# Hosts import this explicitly if they provision the stefan-hacks user.
{ ... }:

{
  users.users."stefan-hacks" = {
    isNormalUser = true;
    description = "stefan-hacks";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "audio"
      "dialout"
    ];
  };
}
