# Short names for applications.
{lib, ...}: {
  programs.bash.shellAliases = {
    # v and nv both expand to nvim; `v` is the muscle-memory alias, `nv` is
    # the explicit one. (vim is unused — nvf owns EDITOR system-wide.)
    v = "nvim";
    nv = "nvim";
    lg = "lazygit";
    b = "btop";
    ff = "fastfetch";
    cpu = "cpufetch";
    cheat = "tldr";
    ts = "tspin";
  };
}
