# System-wide program configuration
{pkgs, ...}: {
  programs = {
    # FIX (2026-12-01): Enable Firefox with native Wayland support.
    # Firefox and Electron apps create Wayland subsurfaces before their parent
    # surfaces are fully mapped, causing "Couldn't map window as subsurface" warnings.
    # These preferences force proper Wayland portal integration.
    # To revert: comment out or remove this programs.firefox block.
    firefox = {
      enable = true;
      preferences = {
        "widget.use-xdg-desktop-portal" = true;
        "widget.use-xdg-desktop-portal.file-picker" = 1;
        "widget.use-xdg-desktop-portal.mime-handler" = 1;
      };
    };

    gpaste.enable = true;

    # fzf — enable bash fuzzy completion and keybindings
    fzf = {
      fuzzyCompletion = true;
      keybindings = true;
    };

    mtr.enable = true;

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    # Use lxqt-openssh-askpass instead of the default x11-ssh-askpass.
    # The default X11 askpass triggers a GNOME/Wayland "Allow inhibiting shortcuts"
    # portal dialog on every invocation because it has no .desktop file registered.
    ssh = {
      enableAskPassword = true;
      askPassword = "${pkgs.lxqt.lxqt-openssh-askpass}/bin/lxqt-openssh-askpass";
    };
  };
}
