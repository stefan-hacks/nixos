# Login account.
{username, ...}: {
  users.users.${username} = {
    isNormalUser = true;
    description = username;
    extraGroups = ["wheel" "networkmanager" "video" "audio" "dialout" "input"];
  };
}
