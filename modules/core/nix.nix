{
  pkgs,
  globals,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    nil
    nixd
  ];

  nixpkgs.config.allowUnfree = true;

  documentation = {
    enable = false;
    man.enable = false;
  };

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
    direnv = {
      enable = true;
      enableZshIntegration = false;
      nix-direnv.enable = true;
      silent = true;
    };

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
