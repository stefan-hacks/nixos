# Login account.
{username, ...}: {
  users.users.${username} = {
    isNormalUser = true;
    description = username;
    # Removed "input" — every process of yours could read every keystroke.
    # kanata runs as its own service (modules/input/kanata) and the HE60
    # keyboard uses uaccess, so the group is not needed.
    extraGroups = ["wheel" "networkmanager" "video" "audio" "dialout"];
  };
}
