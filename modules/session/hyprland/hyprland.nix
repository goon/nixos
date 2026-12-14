{
  modules,
  pkgs,
  ...
}:
{
  requires = [ modules.wayland ];
  nixos = {

    wayland.enable = true;
    programs.hyprland = {
      enable = true;
    };
  };
  homeManager =
    {
      config,
      globals,
      ...
    }:
    {
      home.packages = with pkgs; [
        hyprpolkitagent
      ];
      systemd.user.targets.hyprland-session = {
        Unit = {
          Description = "Hyprland Compositor Session";
          Documentation = "man:systemd.special(7)";
          BindsTo = [ "graphical-session.target" ];
          Wants = [ "graphical-session-pre.target" ];
          After = [ "graphical-session-pre.target" ];
        };
      };

      xdg.configFile."hypr".source =
        config.lib.file.mkOutOfStoreSymlink "${globals.repo}/modules/session/hyprland";
    };
}
