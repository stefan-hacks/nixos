# bat-extras integration: help, man pages and previews.
{lib, ...}: {
  programs.bash.initExtra = ''
    # 'help' is a bash builtin — use 'g' instead
    # COLUMNS=999 prevents GNU coreutils from hard-wrapping at 80 cols
    # when stdout is a pipe; the pager then soft-wraps to terminal width.
    g() { COLUMNS=999 "$@" --help 2>&1 | bathelp; }

    # bathelp: colorised help output using bat (with pager for navigation)
    bathelp() {
      bat --language=help --style=plain --paging=always "$@"
    }

    # Colorised man pages via batman (bat-extras)
    export MANPAGER="batman --paging=always"
    export MANROFFOPT="-c"

    # Additional bat-extras convenience aliases
    alias watch='batwatch'

    # batpipe: make `less` automatically use bat for syntax-highlighted previews
    export LESSOPEN="|batpipe %s"

    # batwatch: watch files for changes and re-print with bat
    bw() {
      [[ $# -ge 1 ]] || { echo "usage: bw <file>..." >&2; return 1; }
      batwatch "$@"
    }

    # prettybat: pretty-print source code and highlight with bat
    pb() {
      [[ $# -ge 1 ]] || { echo "usage: pb <file>..." >&2; return 1; }
      prettybat "$@"
    }
  '';

  programs.bash.shellAliases = {
    man = "batman";
    diff = "batdiff";
  };
}
