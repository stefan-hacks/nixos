# Nix and NixOS.
{lib, ...}: {
  programs.bash.shellAliases = {
    ncd = "cd \"$NIXCFG\"";
    nb = "nix build";
    nbp = "nix build --no-link --print-out-paths";
    ndv = "nix develop";
    nrepl = "nix repl";
    nrepl-pkgs = "nix repl nixpkgs";
    nsr = "nix search nixpkgs";
    nlog = "nix log";
    nwhy = "nix why-depends";
    ntree = "nix-tree";
    nver = "nixos-version";
    ncur = "readlink -f /run/current-system";
    nrepair = "sudo nix-store --verify --check-contents --repair";
    nfc = "nix flake check";
    nfl = "nix flake lock";
    nfm = "nix flake metadata";
    nfs = "nix flake show";
    nfu = "nix flake update";
    nlint = "statix check";
    nfix = "statix fix";
    ndead = "deadnix";
    nfmt = "alejandra $(find . -name '*.nix' -not -path './home/gnome/*' -not -path './.git/*' -not -path './result*/*') && bash .git/hooks/pre-commit";
    ncheck = "alejandra $(find . -name '*.nix' -not -path './home/gnome/*' -not -path './.git/*' -not -path './result*/*') && deadnix --no-lambda-pattern-names . && statix check . && nix flake check";
    nconf = "nix config show";
    update = "nupgrade";
    nls = "nix profile list";
    nreg = "nix registry list";

    nrb = "sudo nixos-rebuild switch --rollback";

    # generations and garbage collection
    ngs = "sudo nix-env --list-generations --profile /nix/var/nix/profiles/system";
    clng = "sudo nix-env --delete-generations old --profile /nix/var/nix/profiles/system";
    ngc7 = "sudo nix-collect-garbage --delete-older-than 7d";
    cln30 = "sudo nix-collect-garbage --delete-older-than 30d";
  };
}
