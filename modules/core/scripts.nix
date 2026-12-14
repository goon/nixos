{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
lib.module config "scripts" true {
  homeManager = _: {
    home.packages = [
      inputs.scripts.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
