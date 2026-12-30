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
