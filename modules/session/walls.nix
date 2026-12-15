{
  inputs,
  ...
}:
{
  home-manager.sharedModules = [
    {
      imports = [ inputs.walls.homeManagerModules.default ];
      walls.enable = true;
    }
  ];
}
