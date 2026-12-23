# Short names for applications.
{lib, ...}: {
  programs.bash.shellAliases = {
    v = "vim";
    nv = "nvim";
    lg = "lazygit";
    b = "btop";
    ff = "fastfetch";
    cpu = "cpufetch";
    cheat = "tldr";
    ts = "tspin";
  };
}
