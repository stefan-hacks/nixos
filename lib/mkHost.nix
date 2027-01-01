# Build one NixOS host with Home Manager wired in.
# Local overlays are applied here so they reach every host's nixpkgs
# instance. python314-doc-fix patches Doc/conf.py so the Sphinx search
# scorer path is absolute (NixOS/nixpkgs#607229); see pkgs/overlays/.
{
  inputs,
  username,
}: let
  pyFix = import ../pkgs/overlays/python314-doc-fix.nix;
  pkgs = import inputs.nixpkgs {
    system = "x86_64-linux";
    # allowUnfree used to live in modules/nix/nixpkgs.nix. When you hand
    # nixosSystem a pre-built pkgs, nixpkgs.config.* must be set at
    # construction time instead; see the assertion that fires otherwise.
    config.allowUnfree = true;
    overlays = [pyFix];
  };
in
  hostName:
    inputs.nixpkgs.lib.nixosSystem {
      # Custom pkgs so local patches (python314-doc-fix) reach this host.
      # nixosSystem still uses nixpkgs.lib.nixosSystem for its eval-config
      # internals but the `pkgs` argument overrides modules' pkgs via
      # specialArgs — modules can still set nixpkgs.config / system etc.
      inherit pkgs;
      specialArgs = {inherit inputs username;};

      modules = [
        ../hosts/${hostName}
        inputs.home-manager.nixosModules.home-manager
        {
          networking.hostName = inputs.nixpkgs.lib.mkDefault hostName;

          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "backup";
            extraSpecialArgs = {inherit inputs;};
          };
        }
      ];
    }
