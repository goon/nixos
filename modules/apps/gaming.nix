{
  lib,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.nix-gaming.nixosModules.pipewireLowLatency
  ];

  hardware.xone.enable = true;

  environment.systemPackages = with pkgs; [
    mangohud
    dualsensectl
    epic-games-launcher
  ];

  programs = {
    steam = {
      enable = true;
      package = pkgs.steamWithMillennium;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];
    };

    gamescope.enable = true;
    gamemode.enable = true;
  };

  environment.variables = {
    SDL_VIDEODRIVER = lib.mkForce "wayland,x11,windows";
  };

  boot.kernel.sysctl = {
    "vm.max_map_count" = 2147483642;
  };

  nix.settings = {
    extra-substituters = [ "https://nix-gaming.cachix.org" ];
    extra-trusted-public-keys = [
      "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
    ];
  };
  home-manager.sharedModules = [
    (_: {
      home.packages = [
        pkgs.jagex-launcher
        pkgs.wfhelper
      ];
    })
  ];
}
