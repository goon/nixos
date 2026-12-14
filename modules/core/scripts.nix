{
  inputs,
  pkgs,
  ...
}:
{
  home-manager.sharedModules = [
    (_: {
      home.packages = [
        inputs.scripts.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    })
  ];
}
