# Rebuild, deploy and inspection helpers. Flake path comes from $NH_FLAKE.
{lib, ...}: {
  programs.bash.initExtra = ''
    export NIXCFG="''${NIXCFG:-$HOME/.config/nixos}"

    _have() { command -v "$1" >/dev/null 2>&1; }

    _nrebuild() {
      local action=$1 host=$HOSTNAME
      shift
      if [[ -n ''${1:-} && $1 != -* ]]; then host=$1; shift; fi
      case $action in
        build | dry-build | build-vm) nixos-rebuild "$action" --flake "$NIXCFG#$host" "$@" ;;
        *) sudo nixos-rebuild "$action" --flake "$NIXCFG#$host" "$@" ;;
      esac
    }

    nsw() { _nrebuild switch "$@"; }
    nbd() { _nrebuild build "$@"; }
    nts() { _nrebuild test "$@"; }
    ndr() { _nrebuild dry-build "$@"; }
    nbt() { _nrebuild boot "$@"; }

    nswn() {
      sudo nixos-rebuild switch --flake "$NIXCFG#''${1:-$HOSTNAME}" --log-format internal-json -v |& nom --json
    }

    ndeploy() {
      [[ $# -ge 2 ]] || { echo "usage: ndeploy <flake-host> <user@address> [switch|boot|test]" >&2; return 1; }
      nixos-rebuild "''${3:-switch}" --flake "$NIXCFG#$1" --target-host "$2" --sudo
    }

    nupgrade() {
      ( cd "$NIXCFG" && nix flake update ) || return
      nsw "$@" || return
      ndiff
      sudo nix-collect-garbage --delete-older-than 7d && nix-store --optimise
    }

    ndiff() {
      local a=''${1:-/run/booted-system} b=''${2:-/run/current-system}
      if _have nvd; then nvd diff "$a" "$b"; else nix store diff-closures "$a" "$b"; fi
    }

    ns() {
      local args=() p
      for p in "$@"; do
        case $p in
          -* | *#* | */*) args+=("$p") ;;
          *) args+=("nixpkgs#$p") ;;
        esac
      done
      nix shell "''${args[@]}"
    }

    nopt()       { nix eval "$NIXCFG#nixosConfigurations.''${2:-$HOSTNAME}.config.$1"; }
    nrepl-host() { nix repl "$NIXCFG#nixosConfigurations.''${1:-$HOSTNAME}"; }
  '';
}
