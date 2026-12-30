{
  self,
  pkgs,
  treefmtEval,
  optionalModules,
  ...
}: {
  formatting = treefmtEval.config.build.check self;
  deadnix = import ./deadnix.nix {inherit self pkgs;};
  host-invariants = import ./host-invariants.nix {inherit self pkgs;};
  no-orphan-modules = import ./no-orphan-modules.nix {inherit self pkgs;};
  optional-modules = import ./optional-modules.nix {inherit self pkgs optionalModules;};
}
