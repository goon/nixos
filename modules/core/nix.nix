{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
lib.module config "nix" true {
  config = {
    nixpkgs.config.allowUnfree = true;

    documentation = {
      enable = false;
      man.enable = false;
    };

    environment.systemPackages = [
      inputs.xin.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    nix = {
      channel.enable = false;
      gc.automatic = false;

      settings = {
        use-xdg-base-directories = true;
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        auto-optimise-store = true;
        warn-dirty = false;
        substituters = [
          "https://nix-community.cachix.org"
          "https://cache.forall.systems"
          "https://sonora.cachix.org"
        ];
        trusted-public-keys = [
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "cache.forall.systems:5PmD7QO4MSF8YgyRZtkSGXRDo96H3bybIf2SsQh8ScI="
          "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
        ];
      };
    };

    programs = {
      nh = {
        enable = true;
        flake = config.globals.repo;
        clean = {
          enable = true;
          dates = "weekly";
          extraArgs = "--keep 5";
        };
      };

      nix-ld.enable = true;
    };
  };

  homeManager = _: {
    home.packages = with pkgs; [
      nil
      nixd
    ];

    programs.direnv = {
      enable = true;
      enableZshIntegration = false;
      nix-direnv.enable = true;
      silent = true;
    };
  };
}
