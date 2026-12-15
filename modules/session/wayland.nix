{
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./xdg.nix
    ./style.nix
    ./greeter.nix
  ];
  config = lib.mkMerge [
    {
      environment.sessionVariables = {
        NIXOS_OZONE_WL = "1";
        SDL_VIDEODRIVER = "wayland";
        CLUTTER_BACKEND = "wayland";
        _JAVA_AWT_WM_NONREPARENTING = "1";
        MOZ_ENABLE_WAYLAND = "1";
        ELECTRON_OZONE_PLATFORM_HINT = "auto";
        XDG_SESSION_TYPE = "wayland";
        MOZ_DBUS_REMOTE = "1";
        QT_QPA_PLATFORM = "wayland";
        QT_AUTO_SCREEN_SCALE_FACTOR = "1";
        QT_SCALE_FACTOR = "1";
        QT_FONT_DPI = "96";
        QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
        GTK_USE_PORTAL = "1";
      };

      programs.dconf.enable = true;

      programs.gpu-screen-recorder.enable = true;
    }
    {
      home-manager.sharedModules = [
        {
          home.packages = with pkgs; [
            playerctl
            libnotify
            wl-clipboard
          ];
        }
      ];
    }
  ];
}
