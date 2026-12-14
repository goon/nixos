{
  pkgs,
  ...
}:
{
  homeManager = _: {
    programs.herdr.enable = true;
    home.packages = with pkgs; [
      herdr-desktop
      herdr-core
    ];
  };
}
