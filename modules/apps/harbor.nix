{ pkgs, ... }: {
  environment.systemPackages = [ pkgs.harbor ];
}
