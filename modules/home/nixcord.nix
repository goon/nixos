_: {
  programs.nixcord = {
    enable = true;
    discord = {
      enable = false;
      phoenix = {
        enable = true;
        clientMod = "sunbird";
      };
    };
    config = {
      useQuickCss = true;
      transparent = true;
      themeLinks = [ ];
      enabledThemes = [ "ruhe.css" ];
    };
  };
}
