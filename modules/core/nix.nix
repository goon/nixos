{
  pkgs,
  inputs,
  globals,
  ...
}:
{
  home-manager.sharedModules = [
    (_: {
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
    })
  ];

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
    };
  };

  programs = {
    nh = {
      enable = true;
      flake = globals.repo;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep 5";
      };
    };

    nix-ld.enable = true;
  };
}
