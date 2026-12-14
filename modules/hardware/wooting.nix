{
  pkgs,
  ...
}:
{
  nixos = {
    services.udev.packages = [ pkgs.wooting-udev-rules ];
    environment.systemPackages = [ pkgs.wootility ];
  };
}
