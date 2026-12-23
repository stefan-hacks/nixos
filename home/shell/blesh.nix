# ble.sh: sourced first, attached last.
{
  lib,
  pkgs,
  ...
}: {
  home.packages = [pkgs.blesh];

  home.file.".blerc".text = ''
    bleopt history_share=1
    bleopt prompt_ps1_final='\[$(tput setaf 6)\]\w \[$(tput sgr0)\]\$ '
    bleopt complete_auto_complete=1
    bleopt complete_menu_complete=1
    bleopt complete_ambiguous=1
  '';

  programs.bash = {
    bashrcExtra = ''
      # ble.sh must be sourced first (interactive shells only); it attaches at the very end
      if [[ $- == *i* ]] && command -v blesh-share >/dev/null 2>&1; then
        source -- "$(blesh-share)"/ble.sh --attach=none

        # Remove ble.sh's read wrapper to prevent "not a valid identifier" errors
        # when carapace/fzf call `read` in completion contexts. ble.sh's read wrapper
        # intercepts all read calls and enters a special interactive mode that breaks
        # non-interactive reads (e.g., here-strings used by carapace completion).
        unset -f read
      fi
    '';

    initExtra = lib.mkOrder 2000 ''
      [[ ! ''${BLE_VERSION-} ]] || ble-attach
    '';
  };
}
