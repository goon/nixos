{
  config,
  lib,
  pkgs,
  ...
}:
lib.module config "phoenix" false {
  homeManager = _: {
    home.packages = [ (pkgs.callPackage ../../pkgs/phoenix.nix { }) ];
  };
}
