{
  inputs,
  ...
}:
{
  home-manager.sharedModules = [
    {
      imports = [ inputs.sonora.homeManagerModules.default ];
      programs.sonora = {
        enable = true;
        settings.appearance = {
          adaptive_theme = false;
          theme = "ruhe";
        };
      };
    }
  ];
}
