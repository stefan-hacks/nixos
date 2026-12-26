{
  self,
  pkgs,
  optionalModules,
  ...
}: let
  extended = self.nixosConfigurations.titan.extendModules {modules = optionalModules;};
in
  pkgs.writeText "optional-modules-evaluate"
  (builtins.unsafeDiscardStringContext extended.config.system.build.toplevel.drvPath)
