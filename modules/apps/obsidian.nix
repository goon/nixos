{
  pkgs,
  ...
}:
{
  homeManager = _: {
    home.packages = [ pkgs.obsidian ];
  };
}
