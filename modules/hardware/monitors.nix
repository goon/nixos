{
  pkgs,
  ...
}:
{
  nixos = {
    environment.systemPackages = with pkgs; [
      brightnessctl
      ddcutil
    ];
  };
}
