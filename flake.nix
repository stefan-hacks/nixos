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

    # DanielTallon/nix-packages — provides the plymouth-nixos-chase boot splash
    # consumed by modules/boot/plymouth.nix. Pre-built on danieltallon.cachix.org
    # (added in modules/nix/binary-caches.nix).
    nix-packages = {
      url = "github:DanielTallon/nix-packages";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    # Stylix — extracts a base16 color scheme from the configured wallpaper and
    # exposes it as `config.lib.stylix.colors`. Only used here to feed the
    # plymouth boot splash; all other targets stay disabled.
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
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

    hostNames = lib.attrNames (lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./hosts));

    # Modules no host imports by default. Evaluated by `nix flake check` so they cannot rot.
    optionalModules = [
      ./modules/services/ollama.nix
      ./modules/virtualisation/podman.nix
      ./modules/virtualisation/dev-containers.nix
      ./modules/virtualisation/k3s.nix
      ./modules/virtualisation/k3s-nginx-demo.nix
    ];
  in {
    # Every directory in hosts/ is a host.
    nixosConfigurations = lib.genAttrs hostNames mkHost;

    checks.${system} = import ./checks {
      inherit self pkgs treefmtEval optionalModules;
    };

    formatter.${system} = treefmtEval.config.build.wrapper;

    devShells.${system}.default = pkgs.mkShellNoCC {
      name = "nixos-quality";
      packages = [pkgs.deadnix pkgs.statix treefmtEval.config.build.wrapper];
    };
  };
}
