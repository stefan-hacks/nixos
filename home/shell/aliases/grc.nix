# Colourised commands with preferred flags.
_: {
  programs.bash.shellAliases = {
    df = "colourify df -hT --exclude-type=tmpfs --exclude-type=devtmpfs";
    free = "colourify free -h";
    lsblk = "colourify lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,UUID";
    lspci = "colourify lspci -v";
  };
}
