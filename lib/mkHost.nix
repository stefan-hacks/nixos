# lib/mkHost.nix — Shared nixosSystem builder.
# Each host still explicitly declares its own system modules;
# this function only wires flake boilerplate (HM, specialArgs, etc.).
{
  inputs,
  nixpkgs,
  home-manager,
}: {
  hostName,
  hostPath,
  hmUserPath,
}: let
  system = "x86_64-linux";
in
  nixpkgs.lib.nixosSystem {
    inherit system;

    specialArgs = {
      inherit inputs hostName;
      usernames = ["stefan-hacks"];
    };

    modules = [
      {nixpkgs.hostPlatform = system;}
      {
        nixpkgs.overlays = [
          (final: _prev: {
            isle = final.callPackage ../pkgs/isle.nix {
              src = inputs.isle;
              version = "1.8.4";
            };
          })
        ];
      }
      hostPath
      home-manager.nixosModules.home-manager
      {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = "backup";
          extraSpecialArgs = {inherit inputs;};
          users.stefan-hacks = {
            imports = [
              inputs.nixdatifier.homeManagerModules.default
              inputs.pure-vim.homeManagerModules.default
              inputs.por-cli.homeManagerModules.default
              hmUserPath
            ];
          };
        };
      }
    ];
  }
