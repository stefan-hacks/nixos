# Session variables.
# EDITOR is set by nvf's `defaultEditor = true` in modules/editors/neovim/
# (which exports nvim system-wide). Setting it here would fight nvf.
{lib, ...}: {
  home = {
    sessionPath = ["$HOME/.local/bin"];
  };
}
