{
  description = "NixOS fleet: ghost, titan, minimal and server";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # Only for packages that stable cannot yet provide (see modules/desktop/clipboard.nix).
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    pure-vim = {
      url = "github:stefan-hacks/pure-vim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixdatifier = {
      url = "github:Muddyblack/nixdatifier";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-graph = {
      url = "github:AlexAntonik/nix-graph";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/latest";
    };

    vellum = {
      url = "github:blackhat-7/vellum.nvim";
      flake = false;
    };

    por-cli = {
      url = "github:stefan-hacks/por-cli";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    kitty-scrollback = {
      url = "github:mikesmithgh/kitty-scrollback.nvim/v8.0.0";
      flake = false;
    };

    # Upstream Isle — GNOME island extension + daemon.
    # Track the latest release tag. A cron job keeps this at the newest GitHub release.
    isle = {
      url = "git+https://github.com/zickrian/isle?ref=refs/tags/v1.9.2";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    treefmt-nix,
    ...
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    inherit (nixpkgs) lib;

    mkHost = import ./lib/mkHost.nix {
      inherit inputs;
      username = "stefan-hacks";
    };

    treefmtEval = treefmt-nix.lib.evalModule pkgs {
      projectRootFile = "flake.nix";
      programs.alejandra.enable = true;
      # Generated files are left as their generators wrote them.
      settings.global.excludes = ["hosts/*/hardware-configuration.nix" "home/gnome/*"];
    };

    # Modules no host imports by default. Evaluated by `nix flake check` so they cannot rot.
    optionalModules = [
      ./modules/services/ollama.nix
      ./modules/virtualisation/podman.nix
      ./modules/virtualisation/dev-containers.nix
      ./modules/virtualisation/k3s.nix
    ];
  in {
    nixosConfigurations = lib.genAttrs ["ghost" "titan" "minimal" "server"] mkHost;

    formatter.${system} = treefmtEval.config.build.wrapper;

    devShells.${system}.default = pkgs.mkShellNoCC {
      name = "nixos-quality";
      packages = [pkgs.deadnix pkgs.statix treefmtEval.config.build.wrapper];
    };

    checks.${system} = {
      formatting = treefmtEval.config.build.check self;

      deadnix = pkgs.runCommand "deadnix-check" {nativeBuildInputs = [pkgs.deadnix];} ''
        deadnix --no-lambda-pattern-names --fail ${self}
        touch $out
      '';

      optional-modules = let
        extended = self.nixosConfigurations.titan.extendModules {modules = optionalModules;};
      in
        pkgs.writeText "optional-modules-evaluate"
        (builtins.unsafeDiscardStringContext extended.config.system.build.toplevel.drvPath);
    };
  };
}
