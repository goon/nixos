{ inputs, username, ... }: {
  home-manager.users.${username} = {
    imports = [ inputs.sonora.homeManagerModules.default ];
    programs.sonora = {
      enable = true;
      settings.appearance = {
        adaptive_theme = false;
        theme = "ruhe";
      };
    };
  };
}
