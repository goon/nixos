{ inputs, pkgs, ... }: {
  home-manager.sharedModules = [
    {
      home.packages = [
        inputs.scripts.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    }
  ];
}
