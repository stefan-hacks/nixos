# Build one NixOS host with Home Manager wired in.
{
  inputs,
  username,
}: hostName:
inputs.nixpkgs.lib.nixosSystem {
  specialArgs = {inherit inputs username;};

  modules = [
    ../hosts/${hostName}
    inputs.home-manager.nixosModules.home-manager
    inputs.stylix.nixosModules.stylix
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "backup";
        extraSpecialArgs = {inherit inputs;};
      };
    }
  ];
}
