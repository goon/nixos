{
  lib,
  pkgs,
  globals,
  ...
}:
{
  imports = [
    ./fonts.nix
    ./mime.nix
  ];

  config = lib.mkMerge [
    {
      security.pam.services.ly.enableGnomeKeyring = true;

      services.displayManager.ly = {
        enable = true;
        settings = {
          animate = true;
          animation = "colormix";
          bg = 0;
          fg = 7;
          tty = 1;
        };
      };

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
        XCURSOR_THEME = "Bibata-Modern-Ice";
        XCURSOR_SIZE = "28";
        TERMINAL = globals.userTerminal;
        BROWSER = lib.removeSuffix ".desktop" globals.apps.browser;
      };

      programs.dconf.enable = true;

      # PACKAGE INTO RUHE
      programs.gpu-screen-recorder.enable = true;

      environment.systemPackages = with pkgs; [
        playerctl
        libnotify
        wl-clipboard
      ];
    }
  ];
}
