# Journal, port, process and archive helpers.
{lib, ...}: {
  programs.bash.initExtra = ''
    jfu()       { sudo journalctl -fu "''${1:?usage: jfu <unit>}"; }
    portcheck() { nc -zv "''${1:?usage: portcheck <host> <port>}" "''${2:?}"; }

    fkill() {
      local pids
      pids=$(ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | sed 1d | fzf -m --reverse | awk '{print $1}')
      [[ -n $pids ]] && kill -"''${1:-15}" $pids
    }

    extract() {
      local f
      for f in "$@"; do
        [[ -f $f ]] || { echo "extract: '$f' is not a file" >&2; continue; }
        case $f in
          *.tar.gz | *.tgz)   tar -xzvf "$f" ;;
          *.tar.bz2 | *.tbz2) tar -xjvf "$f" ;;
          *.tar.xz | *.txz)   tar -xJvf "$f" ;;
          *.tar.zst)          tar --zstd -xvf "$f" ;;
          *.tar)              tar -xvf "$f" ;;
          *.zip)              unzip "$f" ;;
          *.gz)               gunzip "$f" ;;
          *.bz2)              bunzip2 "$f" ;;
          *.xz)               unxz "$f" ;;
          *.zst)              unzstd "$f" ;;
          *.7z)               7z x "$f" ;;
          *)                  echo "extract: unknown format '$f'" >&2 ;;
        esac
      done
    }
  '';
}
