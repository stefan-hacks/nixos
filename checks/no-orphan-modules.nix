{
  self,
  pkgs,
  ...
}:
pkgs.runCommand "no-orphan-modules" {} ''
  cd ${self}
  status=0
  for file in $(find modules -name '*.nix'); do
    grep -rqF "$file" profiles hosts flake.nix checks && continue
    grep -qF "./$(basename "$file")" "$(dirname "$file")/default.nix" 2>/dev/null && continue
    echo "orphaned module: $file"
    status=1
  done
  [ $status -eq 0 ] && touch $out
''
