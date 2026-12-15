{
  inputs,
  ...
}:
{
  home-manager.sharedModules = [
    {
      imports = [ inputs.nixcord.homeModules.nixcord ];

      programs.nixcord = {
        enable = true;
        discord = {
          enable = false;
          phoenix = {
            enable = true;
            sunbird.enable = true;
          };
        };
        config = {
          useQuickCss = true;
          transparent = true;
          themeLinks = [ ];
          enabledThemes = [ "ruhe.css" ];
          plugins = {
            alwaysAnimate.enable = true;
            imageZoom.enable = true;
          };
        };
      };
    }
  ];
}
