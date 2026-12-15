{
  pkgs,
  ...
}:
{
  imports = [ ./wayland.nix ];
  programs.hyprland = {
    enable = true;
  };
  home-manager.sharedModules = [
    (_: {
      wayland.windowManager.hyprland = {
        enable = true;
        configType = "lua";
        package = null;
        systemd.enable = true;
        extraLuaFiles.config = {
          content = ./hyprland.lua;
          autoLoad = true;
        };
      };

      xdg.configFile."hypr/config.lua".force = true;

      home.pointerCursor.hyprcursor.enable = true;

      home.packages = with pkgs; [
        hyprpolkitagent
      ];
    })
  ];
}
