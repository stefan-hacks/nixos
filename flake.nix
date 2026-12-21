{
  description = "NixOS fleet — Ghost, Titan, Minimal and Server (flakes + home-manager)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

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

    # Upstream Isle — removed from flake inputs.
    # To test upstream isle manually, follow the upstream README:
    #   https://github.com/zickrian/isle#installation
    # NixOS users should run the source build:
    #   git clone https://github.com/zickrian/isle.git
    #   cd isle && ./install.sh
    # Then log out and back in, and enable the extension:
    #   gnome-extensions enable isle@zickrian.github.io

    # Disko — declarative disk partitioning for NixOS installs.
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    nixpkgs,
    home-manager,
    treefmt-nix,
    ...
  }: let
    system = "x86_64-linux";

    mkHost = import ./lib/mkHost.nix {inherit inputs nixpkgs home-manager;};

    treefmtEval = treefmt-nix.lib.evalModule nixpkgs.legacyPackages.${system} {
      projectRootFile = "flake.nix";
      programs.alejandra.enable = true;
      programs.deadnix = {
        enable = true;
        no-lambda-pattern-names = true;
      };
    };
  in {
    formatter.${system} = treefmtEval.config.build.wrapper;

    nixosConfigurations = {
      ghost = mkHost {
        hostName = "ghost";
        hostPath = ./hosts/ghost;
        hmUserPath = ./user-level/home-manager/stefan-hacks/hosts/ghost.nix;
      };

      titan = mkHost {
        hostName = "titan";
        hostPath = ./hosts/titan;
        hmUserPath = ./user-level/home-manager/stefan-hacks/hosts/titan.nix;
      };

      minimal = mkHost {
        hostName = "minimal";
        hostPath = ./hosts/minimal;
        hmUserPath = ./user-level/home-manager/stefan-hacks/hosts/minimal.nix;
      };

      server = mkHost {
        hostName = "server";
        hostPath = ./hosts/server;
        hmUserPath = ./user-level/home-manager/stefan-hacks/hosts/server.nix;
      };
    };

    # Development shell with quality-check tools
    devShells.${system}.default = nixpkgs.legacyPackages.${system}.mkShellNoCC {
      name = "nixos-quality";
      packages = with nixpkgs.legacyPackages.${system}; [
        deadnix
        statix
        treefmtEval.config.build.wrapper
      ];
      shellHook = ''
        echo "NixOS quality-check environment"
        echo "  deadnix .       # scan for dead code"
        echo "  statix check    # lint Nix code"
        echo "  nix fmt         # auto-format all files"
        echo "  nix flake check # evaluate all checks"
      '';
    };

    # Flake checks — run automatically during `nix flake check`
    checks.${system}.deadnix =
      nixpkgs.legacyPackages.${system}.runCommand "deadnix-check"
      {
        nativeBuildInputs = [nixpkgs.legacyPackages.${system}.deadnix];
      }
      ''
        cp -r ${./.} src
        chmod -R +w src
        cd src
        deadnix --no-lambda-pattern-names --fail .
        touch $out
      '';
  };
}
