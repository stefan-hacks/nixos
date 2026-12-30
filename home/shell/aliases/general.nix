# General shell aliases.
{lib, ...}: {
  programs.bash.shellAliases = {
    sudo = "sudo "; # trailing space: aliases (colourify, ...) expand after sudo
    c = "clear";
    e = "exit";
    kssh = "kitten ssh";
    src = "source ~/.bashrc";
    h = "history";
    j = "jobs -l";
    ".." = "cd ..";
    "..." = "cd ../..";
    "...." = "cd ../../..";
    cdc = "cd ~/.config";
    rgi = "rg -i";
    sv = "sudoedit";
    showpath = "echo \"$PATH\" | tr : '\\n' | nl";
    biggest = "du -ah . | sort -rh | head -20";
  };
}
