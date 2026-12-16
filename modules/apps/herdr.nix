{ pkgs, ... }: {
  home-manager.sharedModules = [
    {
      programs.herdr.enable = true;
      home.packages = with pkgs; [
        herdr-desktop
        herdr-core
      ];
    }
  ];
}
