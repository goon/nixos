{ inputs, pkgs, ... }: {
  environment.systemPackages = [
    inputs.scripts.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
