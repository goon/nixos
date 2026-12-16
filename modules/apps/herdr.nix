{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    herdr
    herdr-core
    herdr-desktop
  ];
}
