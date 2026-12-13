{ config, lib, pkgs, ... }:

let
  cfg = config.programs.isle;
  uuid = "isle@zickrian.github.io";
  share = "${cfg.package}/share";
in
{
  options.programs.isle = {
    enable = lib.mkEnableOption "Isle, a notch-style island for GNOME";

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.isle;
      defaultText = lib.literalExpression "pkgs.isle";
      description = "The Isle package (see pkgs/isle.nix).";
    };

    linkIntoLocalBin = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = ''
        Also symlink Isle's commands into ~/.local/bin, where upstream's
        installer and docs expect them (isle-setup-voice, isled --doctor, ...).
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ cfg.package ];

    # Same places upstream's install.sh writes to, but as store symlinks.
    xdg.dataFile = {
      "gnome-shell/extensions/${uuid}".source = "${share}/gnome-shell/extensions/${uuid}";
      "dbus-1/services/io.github.zickrian.isle.Daemon.service".source =
        "${share}/dbus-1/services/io.github.zickrian.isle.Daemon.service";
      "dbus-1/services/io.github.zickrian.isle.ShelfWindow.service".source =
        "${share}/dbus-1/services/io.github.zickrian.isle.ShelfWindow.service";
      "fonts/isle/InterVariable.ttf".source =
        "${share}/fonts/truetype/isle/InterVariable.ttf";
    };

    xdg.configFile."systemd/user/isled.service".source =
      "${cfg.package}/lib/systemd/user/isled.service";

    home.file = lib.mkIf cfg.linkIntoLocalBin (
      lib.listToAttrs (
        map
          (n: {
            name = ".local/bin/${n}";
            value.source = "${cfg.package}/bin/${n}";
          })
          [ "isled" "isle-shelf" "isle-whisper" "isle-setup-voice" "isle-charge-limit" ]
      )
    );

    # Enable the systemd user service
    systemd.user.services.isled = {
      Unit = {
        Description = "Isle daemon";
        PartOf = [ "graphical-session.target" ];
      };
      Service = {
        ExecStart = "${cfg.package}/bin/isled";
        Restart = "on-failure";
      };
      Install = {
        WantedBy = [ "graphical-session.target" ];
      };
    };

    # Isle settings: glass top bar style (what install.sh sets on first install).
    dconf.settings."org/gnome/shell/extensions/isle" = {
      top-bar-style = lib.mkDefault "glass";
      island-in-top-bar = lib.mkDefault true;
    };
  };
}
