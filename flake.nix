{
  description = "blazingly mid nixos configuration";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    nix-gaming.url = "github:fufexan/nix-gaming";
    nix-gaming.inputs.nixpkgs.follows = "nixpkgs";

    nix-flatpak.url = "github:gmodena/nix-flatpak";

    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    spicetify-nix.inputs.nixpkgs.follows = "nixpkgs";

    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";

    nvf.url = "github:NotAShelf/nvf";
    nvf.inputs.nixpkgs.follows = "nixpkgs";

    nixcord.url = "github:FlameFlag/nixcord";
    nixcord.inputs.nixpkgs.follows = "nixpkgs";

    sonora.url = "github:sonorahq/sonora";

    nix-craftapps.url = "github:olafkfreund/nix-craftapps";
    nix-craftapps.inputs.nixpkgs.follows = "nixpkgs";

    xin.url = "github:goon/xin";
    xin.inputs.nixpkgs.follows = "nixpkgs";

    scripts.url = "github:goon/scripts";
    scripts.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      ...
    }:
    let
      forge = import ./lib/forge.nix { inherit inputs nixpkgs; };
    in
    {
      nixosConfigurations = {
        desktop = forge {
          username = "michael";
          stateVersion = "25.11";
          host = "desktop";
        };
        sandbox = forge {
          username = "virt";
          stateVersion = "25.11";
          host = "sandbox";
        };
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
