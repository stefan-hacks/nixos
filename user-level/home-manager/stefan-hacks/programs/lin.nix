# Home Manager module for Lin — restores the Hermes Agent from the lin repo.
# The lin repo (https://github.com/stefan-hacks/lin) contains the canonical
# backup of skills, memories, configuration, and state in its hermes/ directory.
# This module keeps ~/.hermes/ in sync with the repo so Lin can be fully
# restored on any machine with zero loss.
{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.programs.lin;
  linRepoDir = "${config.home.homeDirectory}/.local/share/lin";
  hermesDest = "${config.home.homeDirectory}/.hermes";
in {
  options.programs.lin = {
    enable = lib.mkEnableOption "Lin — Hermes Agent backup and restoration";

    repoUrl = lib.mkOption {
      type = lib.types.str;
      default = "https://github.com/stefan-hacks/lin.git";
      description = "Git URL for the lin repository.";
    };

    branch = lib.mkOption {
      type = lib.types.str;
      default = "main";
      description = "Branch to track.";
    };

    syncOnActivation = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Sync hermes/ from the repo into ~/.hermes on every home-manager activation.";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.git pkgs.rsync];

    home.activation.linSync = lib.hm.dag.entryAfter ["writeBoundary"] ''
      repoDir="${linRepoDir}"
      hermesDest="${hermesDest}"

      if [[ ! -d "$repoDir/.git" ]]; then
        $DRY_RUN_CMD mkdir -p "$repoDir"
        $DRY_RUN_CMD ${pkgs.git}/bin/git clone --branch ${cfg.branch} ${cfg.repoUrl} "$repoDir"
      elif ${lib.boolToString cfg.syncOnActivation}; then
        # Fetch latest; if dirty locally we leave it alone (user may have unpushed changes)
        $DRY_RUN_CMD ${pkgs.git}/bin/git -C "$repoDir" fetch origin ${cfg.branch} || true
        # Only reset if working tree is clean
        if $DRY_RUN_CMD ${pkgs.git}/bin/git -C "$repoDir" diff --quiet; then
          $DRY_RUN_CMD ${pkgs.git}/bin/git -C "$repoDir" reset --hard "origin/${cfg.branch}" || true
        fi
      fi

      # Sync hermes/ into ~/.hermes/ using rsync for atomicity and deletion of stale files.
      # Exclude lock files that are runtime-generated and shouldn't be copied back blindly.
      if [[ -d "$repoDir/hermes" ]]; then
        $DRY_RUN_CMD ${pkgs.rsync}/bin/rsync -a --delete \
          --exclude='*.lock' \
          --exclude='.locks/' \
          "$repoDir/hermes/" "$hermesDest/"
      fi
    '';
  };
}
