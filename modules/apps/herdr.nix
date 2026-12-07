{
  config,
  lib,
  pkgs,
  ...
}:
lib.module config "herdr" false {
  homeManager = _: {
    programs.herdr.enable = true;
    home.packages = with pkgs; [
      herdr-desktop
      herdr-core
    ];
  };
}
