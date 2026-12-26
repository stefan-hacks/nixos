{
  self,
  pkgs,
  ...
}:
pkgs.runCommand "deadnix-check" {
  nativeBuildInputs = [pkgs.deadnix];
} ''
  deadnix --no-lambda-pattern-names --fail ${self}
  touch $out
''
