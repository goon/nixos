{
  description = "blazingly mid nixos configuration";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    nix-gaming.url = "github:fufexan/nix-gaming";
    nix-gaming.inputs.nixpkgs.follows = "nixpkgs";

    nix-flatpak.url = "github:gmodena/nix-flatpak";

    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";

    nvf.url = "github:NotAShelf/nvf";
    nvf.inputs.nixpkgs.follows = "nixpkgs";

    nixcord.url = "github:FlameFlag/nixcord";
    nixcord.inputs.nixpkgs.follows = "nixpkgs";

    # No follows: sonora pins its own nixpkgs; overriding breaks its binary cache.
    sonora.url = "github:sonorahq/sonora";

    nix-craftapps.url = "github:olafkfreund/nix-craftapps";
    nix-craftapps.inputs.nixpkgs.follows = "nixpkgs";

    xin.url = "github:goon/xin";
    xin.inputs.nixpkgs.follows = "nixpkgs";

    scripts.url = "github:goon/scripts";
    scripts.inputs.nixpkgs.follows = "nixpkgs";

    walls.url = "github:goon/walls";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      ...
    }:
    let
      mkHost =
        host: username:
        let
          repo = "/home/${username}/.nixos";
          globals = import ./modules/globals.nix { inherit username repo; };
        in
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            inherit
              inputs
              username
              repo
              globals
              ;
            inherit (nixpkgs) lib;
          };
          modules = [
            inputs.home-manager.nixosModules.default
            inputs.xin.nixosModules.default
            inputs.nix-flatpak.nixosModules.nix-flatpak
            ./modules/core
            ./hosts/${host}
            {
              nixpkgs.overlays = [
                (import ./pkgs)
                inputs.scripts.overlays.default
              ];
              system.stateVersion = "25.11";
              home-manager = {
                useGlobalPkgs = true;
                backupFileExtension = "backup";
                sharedModules = [
                  inputs.walls.homeManagerModules.default
                  inputs.nixcord.homeModules.nixcord
                  inputs.nvf.homeModules.default
                  inputs.sonora.homeManagerModules.default
                ];
                extraSpecialArgs = {
                  inherit
                    inputs
                    username
                    repo
                    globals
                    ;
                };
                users.${username} = {
                  home = {
                    inherit username;
                    stateVersion = "25.11";
                    homeDirectory = globals.paths.home;
                  };
                };
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        desktop = mkHost "desktop" "michael";
        sandbox = mkHost "sandbox" "virt";
      };

      formatter = nixpkgs.lib.genAttrs [ "x86_64-linux" ] (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        (inputs.treefmt-nix.lib.evalModule pkgs ./formatter.nix).config.build.wrapper
      );

      checks = nixpkgs.lib.genAttrs [ "x86_64-linux" ] (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          formatting = (inputs.treefmt-nix.lib.evalModule pkgs ./formatter.nix).config.build.check self;
        }
      );
    };
}
