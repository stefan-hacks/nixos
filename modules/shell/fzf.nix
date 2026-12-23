# fzf completion and key bindings for bash.
{lib, ...}: {
  programs.fzf = {
    fuzzyCompletion = true;
    keybindings = true;
  };
}
