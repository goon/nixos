{
  pkgs,
  ...
}:
{
  homeManager = _: {
    home.packages = [ pkgs.harbor ];
  };
}
