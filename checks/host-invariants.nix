# Rules every host must satisfy. Evaluation only; builds no system.
{
  self,
  pkgs,
  ...
}: let
  inherit (pkgs) lib;

  problems = name: host: let
    c = host.config;
    rule = ok: message: lib.optional (!ok) "${name}: ${message}";
  in
    rule c.boot.plymouth.enable "Plymouth is off"
    ++ rule (c.boot.plymouth.theme == c.boot.plymouth.chaseTheme) "splash theme overridden"
    ++ rule (!c.services.displayManager.autoLogin.enable || c.boot.initrd.luks.devices != {})
    "autologin without LUKS";

  failed = lib.concatLists (lib.mapAttrsToList problems self.nixosConfigurations);
in
  assert lib.assertMsg (failed == []) (lib.concatStringsSep "; " failed);
    pkgs.writeText "host-invariants" "ok"
